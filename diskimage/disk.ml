let output = "diskexample.img"

let () =
  let g = new Guestfs.guestfs () in
  g#disk_create output "raw" (Int64.of_int (10 * 1024 * 1024));
  g#set_trace true;
  g#add_drive_opts ~format:"raw" ~readonly:false output;
  g#launch ();
  let devices = g#list_devices () in
  if Array.length devices <> 1 then
    failwith "error: expected a single device form list-devices";
  g#part_disk devices.(0) "mbr";
  let partitions = g#list_partitions () in
  if Array.length partitions <> 1 then
    failwith "error: expected a single partition from list-partitions";
  g#mkfs "ext4" partitions.(0);
  g#mount partitions.(0) "/";
  g#touch "/empty";
  let message = "Hola, mundo\n" in
  g#write "/hello" message;
  g#mkdir "/foo";
  g#upload "/etc/resolv.conf" "/foo/resolv.conf";
  g#shutdown();
  g#close ()
