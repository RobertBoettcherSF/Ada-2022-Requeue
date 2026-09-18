pragma Ada_2022;

package body Requeue_Demo is

   protected Server is
      entry Submit;
      entry Finish;
      function Finished return Boolean;
   private
      Done    : Boolean := False;
      Pending : Boolean := False;
   end Server;

   protected body Server is
      entry Submit when True is
      begin
         Pending := True;
         --  Hand off to Finish entry (same protected object).
         requeue Finish;
      end Submit;

      entry Finish when Pending is
      begin
         Pending := False;
         Done := True;
      end Finish;

      function Finished return Boolean is
      begin
         return Done;
      end Finished;
   end Server;

   function Submit_And_Finish return Boolean is
   begin
      Server.Submit;
      return Server.Finished;
   end Submit_And_Finish;

end Requeue_Demo;
