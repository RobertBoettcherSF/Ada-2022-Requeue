--  Ada 2022 topic: requeue to another entry.
pragma Ada_2022;

package Requeue_Demo is

   --  Call Server.Submit; internal requeue to Finish when busy path taken.
   --  Returns True if the requeued Finish entry ran.
   function Submit_And_Finish return Boolean;

end Requeue_Demo;
