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
}