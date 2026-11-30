using Business;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;

namespace KMC
{
    /// <summary>
    /// Summary description for KMC_Service
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class KMC_Service : System.Web.Services.WebService
    {

        [WebMethod]
        public Business.User login(string username, string password)
        {
            //   try
            //   {
            //       Business. User user = new Business.User();
            //        user.Username = username;
            //        user.Password = password;

            //       if (user.Login())
            //        {
            //           return user;
            //      }
            //       else
            //     {
            //            return null;
            //       }
            //   }
            //   catch
            //  {
            //     throw;
            //   }
            //}
            Business.User user = new Business.User();
            user.Username = username;
            user.Password = password;

            if (user.Login())
            {
                return new Business.User
                {
                    UserID = user.UserID,
                    FullName = user.FullName,
                    Role = user.Role
                };
            }
            else {
                return null;
            }

        }


        [WebMethod]
        public int ResetPassword(string username, string newPassword)
        {
            Business.User user = new Business.User()
            {
                Username = username,
                Password = newPassword

            };
            if (!user.IsUserExists()) throw new Exception("Username not found!");
            return user.ResetPassword();
        }
        [WebMethod]
        public int AddEvent(String name, DateTime date, string time, string location, string description, int categoryId, int userId)
        {
            try
            {
                Events ev = new Events();
                ev.EventName = name;
                ev.EventDate = date;
                ev.EventTime = TimeSpan.Parse(time);
                ev.Location = location;
                ev.Description = description;
                ev.CategoryID = categoryId;
                ev.UserID = userId;

                ev.OrganizerID = ev.GetOrganizerIdByUserId();
                return ev.AddEvent();

            }
            catch
            {
                throw;
            }
        }
        [WebMethod]
        public int UpdateEvent(int eventId, string name, DateTime date, string time, string location, string description, int categoryId)
        {
            try
            {
                Events ev = new Events();

                ev.EventID = eventId;
                ev.EventName = name;
                ev.EventDate = date;
                ev.EventTime = TimeSpan.Parse(time);
                ev.Location = location;
                ev.Description = description;
                ev.CategoryID = categoryId;

                return ev.UpdateEvent();

            }
            catch
            {
                throw;
            }
        }
        [WebMethod]
        public int DeleteEvent(int eventId)
        {
            try
            {
                Events ev = new Events();
                ev.EventID = eventId;

                return ev.DeleteEvent();
            }
            catch
            {
                throw;
            }

        }
        [WebMethod]
        public DataTable GetAllEvents()
        {
            Events ev = new Events();
            return ev.GetAllEvents();

        }
        [WebMethod]
        public DataTable GetCategories()
        {
            Events ev = new Events();
            return ev.GetCategories();
        }
        [WebMethod]
        public DataTable GetEventById(int eventId)
        {
            Events ev = new Events();
            ev.EventID = eventId;
            return ev.GetEventById();
        }
        [WebMethod]
        public DataTable GetOrganizerProfile(int userId)
        {
            Organizer org = new Organizer();
            org.UserID = userId;
            return org.GetOrganizerByUserId();
        }
        [WebMethod]
        public DataTable GetEventByOrganizer(int userId)
        {
            Events ev = new Events();

            ev.UserID = userId;
            ev.OrganizerID = ev.GetOrganizerIdByUserId();
            return ev.GetEventsByOrganizer();
        }
        [WebMethod]
        public int UpdateOrganizerProfile(int userId, string fullName, string email, string phone, string orgName, string profileImage)
        {

            Organizer org = new Organizer();
            org.UserID = userId;
            org.FullName = fullName;
            org.Email = email;
            org.Phone = phone;
            org.OrganizationName = orgName;
            org.ProfileImage = profileImage;

            return org.UpdateOrganizerProfile();
        }
        [WebMethod]
        public static DataSet SearchEvents(String name, string date, string category) {
            Search_event se = new Search_event();

            se.EventDate = date;


            return se.SearchEvent();
        }
        [WebMethod]
        public DataTable GetUpcomingEvents() {
            Events ev = new Events();
            return ev.GetUpcomingEvents();
        }

        [WebMethod]
        public string RegisterUser(string name, string email, string phone, int eventId) {
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(phone))
                return "All fields required";
            PublicUsers puser = new PublicUsers();

            puser.FullName = name;
            puser.Email = email;
            puser.Phone = phone;
            puser.EventID = eventId;

            int result = puser.InsertPublicUser();

            if (result > 0)
                return "Success";
            else
                return "Fail";
        }
        [WebMethod]
        public DataTable GetParticipant(int eventId) {
            Events ev = new Events();
            ev.EventID = eventId;
            return ev.GetParticipantsByEvent();
        }

        [WebMethod]
        public DataTable GetAllOrganizers() {
            Organizer org = new Organizer();
            return org.GetAllOrganizers();
        } 
        
    [WebMethod]
        public int RegisterOrganizer(string fullName, string OrgName, string email, string phone, string username, string password) {
            Organizer org = new Organizer();
            org.FullName = fullName;
            org.OrganizationName = OrgName;
            org.Email = email;
            org.Phone = phone;
            org.Username = username;
            org.Password = password;

            if (org.IsUsernameExists())
            {
                throw new Exception("Username already exists!");
            }

                return org.Register();
            }

        }
    }


      
        
      

