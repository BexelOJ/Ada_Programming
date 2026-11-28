with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Synchronized_Queue_Interfaces;
with Ada.Containers.Bounded_Synchronized_Queues;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Synchronized_Queues_01 is

   --------------------------------------------------
   --            QUEUE INTERFACE                   --
   --------------------------------------------------

   package Queue_Interface is new
     Ada.Containers.Synchronized_Queue_Interfaces
       (Element_Type => Integer);

   --------------------------------------------------
   --            QUEUE DECLARATION                  --
   --------------------------------------------------

   package Queues is new
     Ada.Containers.Bounded_Synchronized_Queues
       (Queue_Interfaces => Queue_Interface,
        Default_Capacity => 10);

   Data : Queues.Queue;

   Value : Integer;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       SYNCHRONIZED QUEUE           ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  ENQUEUE                      --
   --------------------------------------------------

   Queues.Enqueue(Data, 10);
   Queues.Enqueue(Data, 20);
   Queues.Enqueue(Data, 30);
   Queues.Enqueue(Data, 40);

   Put_Line("Four elements enqueued");

   --------------------------------------------------
   --                  QUEUE SIZE                   --
   --------------------------------------------------

   Put_Line(
      "Current Size:" &
      Ada.Containers.Count_Type'Image(
         Queues.Current_Use(Data)
      )
   );

   --------------------------------------------------
   --                  DEQUEUE                      --
   --------------------------------------------------

   while Queues.Current_Use(Data) > 0 loop

      Queues.Dequeue(Data, Value);

      Put_Line(
         "Dequeued:" &
         Integer'Image(Value)
      );

   end loop;

   --------------------------------------------------
   --                QUEUE STATISTICS               --
   --------------------------------------------------

   Put_Line(
      "Final Size:" &
      Ada.Containers.Count_Type'Image(
         Queues.Current_Use(Data)
      )
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Synchronized_Queues_01;



----------------------------------------------------
--Output:


----------------------------------------------------
