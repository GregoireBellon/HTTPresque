type t = { status : Status.t; body : string option }

let make ?body status = { status; body }

let into_buffer ?(buffer = Buffer.create 512) (response : t) =
  let _ = Status.into_buffer ~buffer response.status in
  let () = Buffer.add_string buffer "\r\n" in
  (* add the headers here *)
  let () = Buffer.add_string buffer "\r\n" in
  let () = Buffer.add_string buffer (Option.value ~default:"" response.body) in
  buffer
