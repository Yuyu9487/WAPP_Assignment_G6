using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Web;

/// <summary>
/// Summary description for PasswordHasher
/// </summary>
public static class PasswordHasher
{
    private const int Iteractions = 600000;


    public static string Hash(string password)
    {
        byte[] salt = new byte[16];

        using (RandomNumberGenerator rng = RandomNumberGenerator.Create())
        {
            rng.GetBytes(salt);
        }

        using(var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iteractions, HashAlgorithmName.SHA256))
        {
            byte[] hash = pbkdf2.GetBytes(32);

            return "PBKDF2-SHA256$" + Iteractions + "$" + Convert.ToBase64String(salt) + "$" + Convert.ToBase64String(hash);
        }
    }

    //sign in: verify the password
    public static bool Verify(string password, string storedHash)
    {
        try
        {
            string[] parts = storedHash.Split('$');

            if (parts.Length != 4 || parts[0] != "PBKDF2-SHA256")
            {
                return false;
            }

            int iterations = int.Parse(parts[1]);

            if (iterations < 10000 || iterations > 2000000)
            {
                return false;
            }

            byte[] salt = Convert.FromBase64String(parts[2]);
            byte[] expectedHash = Convert.FromBase64String(parts[3]);

            if (salt.Length != 16 || expectedHash.Length != 32)
            {
                return false;
            }

            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, iterations, HashAlgorithmName.SHA256))
            {
                byte[] actualHash = pbkdf2.GetBytes(32);

                int difference = 0;

                for (int i = 0; i < expectedHash.Length; i++)
                {
                    difference |= expectedHash[i] ^ actualHash[i];
                }

                return difference == 0;
            }
        }
        catch (FormatException)
        {
            return false;
        }
        catch (OverflowException)
        {
            return false;
        }
    }
}