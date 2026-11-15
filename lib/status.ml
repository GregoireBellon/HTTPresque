open Result
open Option

(** https://www.iana.org/assignments/http-status-codes *)
module Code = struct
  type t =
    | Custom of int  (** Custom is not forbidden *)
    | S100  (** reference: https://www.iana.org/go/rfc9110#section-15.2.1 *)
    | S101  (** reference: https://www.iana.org/go/rfc9110#section-15.2.2 *)
    | S102  (** https://www.iana.org/go/rfc2518 *)
    | S103  (** https://www.iana.org/go/rfc8297 *)
    | S104
        (** https://www.iana.org/go/draft-ietf-httpbis-resumable-upload-05 *)
    | S200  (** reference: https://www.iana.org/go/rfc9110#section-15.3.1 *)
    | S201  (** reference: https://www.iana.org/go/rfc9110#section-15.3.2 *)
    | S202  (** reference: https://www.iana.org/go/rfc9110#section-15.3.3 *)
    | S203  (** reference: https://www.iana.org/go/rfc9110#section-15.3.4 *)
    | S204  (** reference: https://www.iana.org/go/rfc9110#section-15.3.5 *)
    | S205  (** reference: https://www.iana.org/go/rfc9110#section-15.3.6 *)
    | S206  (** reference: https://www.iana.org/go/rfc9110#section-15.3.7 *)
    | S207  (** https://www.iana.org/go/rfc4918 *)
    | S208  (** https://www.iana.org/go/rfc5842 *)
    | S226  (** https://www.iana.org/go/rfc3229 *)
    | S300  (** reference: https://www.iana.org/go/rfc9110#section-15.4.1 *)
    | S301  (** reference: https://www.iana.org/go/rfc9110#section-15.4.2 *)
    | S302  (** reference: https://www.iana.org/go/rfc9110#section-15.4.3 *)
    | S303  (** reference: https://www.iana.org/go/rfc9110#section-15.4.4 *)
    | S304  (** reference: https://www.iana.org/go/rfc9110#section-15.4.5 *)
    | S305  (** reference: https://www.iana.org/go/rfc9110#section-15.4.6 *)
    | S306  (** reference: https://www.iana.org/go/rfc9110#section-15.4.7 *)
    | S307  (** reference: https://www.iana.org/go/rfc9110#section-15.4.8 *)
    | S308  (** reference: https://www.iana.org/go/rfc9110#section-15.4.9 *)
    | S400  (** reference: https://www.iana.org/go/rfc9110#section-15.5.1 *)
    | S401  (** reference: https://www.iana.org/go/rfc9110#section-15.5.2 *)
    | S402  (** reference: https://www.iana.org/go/rfc9110#section-15.5.3 *)
    | S403  (** reference: https://www.iana.org/go/rfc9110#section-15.5.4 *)
    | S404  (** reference: https://www.iana.org/go/rfc9110#section-15.5.5 *)
    | S405  (** reference: https://www.iana.org/go/rfc9110#section-15.5.6 *)
    | S406  (** reference: https://www.iana.org/go/rfc9110#section-15.5.7 *)
    | S407  (** reference: https://www.iana.org/go/rfc9110#section-15.5.8 *)
    | S408  (** reference: https://www.iana.org/go/rfc9110#section-15.5.9 *)
    | S409  (** reference: https://www.iana.org/go/rfc9110#section-15.5.10 *)
    | S410  (** reference: https://www.iana.org/go/rfc9110#section-15.5.11 *)
    | S411  (** reference: https://www.iana.org/go/rfc9110#section-15.5.12 *)
    | S412  (** reference: https://www.iana.org/go/rfc9110#section-15.5.13 *)
    | S413  (** reference: https://www.iana.org/go/rfc9110#section-15.5.14 *)
    | S414  (** reference: https://www.iana.org/go/rfc9110#section-15.5.15 *)
    | S415  (** reference: https://www.iana.org/go/rfc9110#section-15.5.16 *)
    | S416  (** reference: https://www.iana.org/go/rfc9110#section-15.5.17 *)
    | S417  (** reference: https://www.iana.org/go/rfc9110#section-15.5.18 *)
    | S418  (** reference: https://www.iana.org/go/rfc9110#section-15.5.19 *)
    | S421  (** reference: https://www.iana.org/go/rfc9110#section-15.5.20 *)
    | S422  (** reference: https://www.iana.org/go/rfc9110#section-15.5.21 *)
    | S423  (** https://www.iana.org/go/rfc4918 *)
    | S424  (** https://www.iana.org/go/rfc4918 *)
    | S425  (** https://www.iana.org/go/rfc8470 *)
    | S426  (** reference: https://www.iana.org/go/rfc9110#section-15.5.22 *)
    | S428  (** https://www.iana.org/go/rfc6585 *)
    | S429  (** https://www.iana.org/go/rfc6585 *)
    | S431  (** https://www.iana.org/go/rfc6585 *)
    | S451  (** https://www.iana.org/go/rfc7725 *)
    | S500  (** reference: https://www.iana.org/go/rfc9110#section-15.6.1 *)
    | S501  (** reference: https://www.iana.org/go/rfc9110#section-15.6.2 *)
    | S502  (** reference: https://www.iana.org/go/rfc9110#section-15.6.3 *)
    | S503  (** reference: https://www.iana.org/go/rfc9110#section-15.6.4 *)
    | S504  (** reference: https://www.iana.org/go/rfc9110#section-15.6.5 *)
    | S505  (** reference: https://www.iana.org/go/rfc9110#section-15.6.6 *)
    | S506  (** https://www.iana.org/go/rfc2295 *)
    | S507  (** https://www.iana.org/go/rfc4918 *)
    | S508  (** https://www.iana.org/go/rfc5842 *)
    | S510  (** https://www.iana.org/go/rfc2774 *)
    | S511  (** https://www.iana.org/go/rfc6585 *)

  let code_of_int = function
    | c when c < 100 -> Error ()
    | c when c >= 600 -> Error ()
    | 100 -> Ok S100
    | 101 -> Ok S101
    | 102 -> Ok S102
    | 103 -> Ok S103
    | 104 -> Ok S104
    | 200 -> Ok S200
    | 201 -> Ok S201
    | 202 -> Ok S202
    | 203 -> Ok S203
    | 204 -> Ok S204
    | 205 -> Ok S205
    | 206 -> Ok S206
    | 207 -> Ok S207
    | 208 -> Ok S208
    | 226 -> Ok S226
    | 300 -> Ok S300
    | 301 -> Ok S301
    | 302 -> Ok S302
    | 303 -> Ok S303
    | 304 -> Ok S304
    | 305 -> Ok S305
    | 306 -> Ok S306
    | 307 -> Ok S307
    | 308 -> Ok S308
    | 400 -> Ok S400
    | 401 -> Ok S401
    | 402 -> Ok S402
    | 403 -> Ok S403
    | 404 -> Ok S404
    | 405 -> Ok S405
    | 406 -> Ok S406
    | 407 -> Ok S407
    | 408 -> Ok S408
    | 409 -> Ok S409
    | 410 -> Ok S410
    | 411 -> Ok S411
    | 412 -> Ok S412
    | 413 -> Ok S413
    | 414 -> Ok S414
    | 415 -> Ok S415
    | 416 -> Ok S416
    | 417 -> Ok S417
    | 418 -> Ok S418
    | 421 -> Ok S421
    | 422 -> Ok S422
    | 423 -> Ok S423
    | 424 -> Ok S424
    | 425 -> Ok S425
    | 426 -> Ok S426
    | 428 -> Ok S428
    | 429 -> Ok S429
    | 431 -> Ok S431
    | 451 -> Ok S451
    | 500 -> Ok S500
    | 501 -> Ok S501
    | 502 -> Ok S502
    | 503 -> Ok S503
    | 504 -> Ok S504
    | 505 -> Ok S505
    | 506 -> Ok S506
    | 507 -> Ok S507
    | 508 -> Ok S508
    | 510 -> Ok S510
    | 511 -> Ok S511
    | c -> Ok (Custom c)

  let int_of_code = function
    | Custom c -> c
    | S100 -> 100
    | S101 -> 101
    | S102 -> 102
    | S103 -> 103
    | S104 -> 104
    | S200 -> 200
    | S201 -> 201
    | S202 -> 202
    | S203 -> 203
    | S204 -> 204
    | S205 -> 205
    | S206 -> 206
    | S207 -> 207
    | S208 -> 208
    | S226 -> 226
    | S300 -> 300
    | S301 -> 301
    | S302 -> 302
    | S303 -> 303
    | S304 -> 304
    | S305 -> 305
    | S306 -> 306
    | S307 -> 307
    | S308 -> 308
    | S400 -> 400
    | S401 -> 401
    | S402 -> 402
    | S403 -> 403
    | S404 -> 404
    | S405 -> 405
    | S406 -> 406
    | S407 -> 407
    | S408 -> 408
    | S409 -> 409
    | S410 -> 410
    | S411 -> 411
    | S412 -> 412
    | S413 -> 413
    | S414 -> 414
    | S415 -> 415
    | S416 -> 416
    | S417 -> 417
    | S418 -> 418
    | S421 -> 421
    | S422 -> 422
    | S423 -> 423
    | S424 -> 424
    | S425 -> 425
    | S426 -> 426
    | S428 -> 428
    | S429 -> 429
    | S431 -> 431
    | S451 -> 451
    | S500 -> 500
    | S501 -> 501
    | S502 -> 502
    | S503 -> 503
    | S504 -> 504
    | S505 -> 505
    | S506 -> 506
    | S507 -> 507
    | S508 -> 508
    | S510 -> 510
    | S511 -> 511

  let reason_of_code = function
    | Custom _ -> None
    | S100 -> Some "Continue"
    | S101 -> Some "Switching Protocols"
    | S102 -> Some "Processing"
    | S103 -> Some "Early Hints"
    | S104 -> Some "Upload Resumption Supported"
    | S200 -> Some "OK"
    | S201 -> Some "Created"
    | S202 -> Some "Accepted"
    | S203 -> Some "Non-Authoritative Information"
    | S204 -> Some "No Content"
    | S205 -> Some "Reset Content"
    | S206 -> Some "Partial Content"
    | S207 -> Some "Multi-Status"
    | S208 -> Some "Already Reported"
    | S226 -> Some "IM Used"
    | S300 -> Some "Multiple Choices"
    | S301 -> Some "Moved Permanently"
    | S302 -> Some "Found"
    | S303 -> Some "See Other"
    | S304 -> Some "Not Modified"
    | S305 -> Some "Use Proxy"
    | S306 -> Some "(Unused)"
    | S307 -> Some "Temporary Redirect"
    | S308 -> Some "Permanent Redirect"
    | S400 -> Some "Bad Request"
    | S401 -> Some "Unauthorized"
    | S402 -> Some "Payment Required"
    | S403 -> Some "Forbidden"
    | S404 -> Some "Not Found"
    | S405 -> Some "Method Not Allowed"
    | S406 -> Some "Not Acceptable"
    | S407 -> Some "Proxy Authentication Required"
    | S408 -> Some "Request Timeout"
    | S409 -> Some "Conflict"
    | S410 -> Some "Gone"
    | S411 -> Some "Length Required"
    | S412 -> Some "Precondition Failed"
    | S413 -> Some "Content Too Large"
    | S414 -> Some "URI Too Long"
    | S415 -> Some "Unsupported Media Type"
    | S416 -> Some "Range Not Satisfiable"
    | S417 -> Some "Expectation Failed"
    | S418 -> Some "(Unused)"
    | S421 -> Some "Misdirected Request"
    | S422 -> Some "Unprocessable Content"
    | S423 -> Some "Locked"
    | S424 -> Some "Failed Dependency"
    | S425 -> Some "Too Early"
    | S426 -> Some "Upgrade Required"
    | S428 -> Some "Precondition Required"
    | S429 -> Some "Too Many Requests"
    | S431 -> Some "Request Header Fields Too Large"
    | S451 -> Some "Unavailable For Legal Reasons"
    | S500 -> Some "Internal Server Error"
    | S501 -> Some "Not Implemented"
    | S502 -> Some "Bad Gateway"
    | S503 -> Some "Service Unavailable"
    | S504 -> Some "Gateway Timeout"
    | S505 -> Some "HTTP Version Not Supported"
    | S506 -> Some "Variant Also Negotiates"
    | S507 -> Some "Insufficient Storage"
    | S508 -> Some "Loop Detected"
    | S510 -> Some "Not Extended"
    | S511 -> Some "Network Authentication Required"

  let equal c1 c2 = int_of_code c1 == int_of_code c2

  let repr code =
    Printf.sprintf "%i : %s" (int_of_code code)
      (code |> reason_of_code |> value ~default:"Custom status code")
end

type t = { code : Code.t; reason : string option }

let make ?reason code = { code; reason }
let http_version = "1.1"

let infer_reason = function
  | { code = c; reason = None } -> Code.reason_of_code c
  | { code = _; reason = r } -> r

(* https://www.rfc-editor.org/info/rfc9112/#name-status-line *)
let into_buffer ?(buffer = Buffer.create 512) status =
  let () = Buffer.add_string buffer ("HTTP/" ^ http_version) in
  let () = Buffer.add_char buffer ' ' in
  let () =
    Buffer.add_string buffer (status.code |> Code.int_of_code |> string_of_int)
  in
  let () = Buffer.add_char buffer ' ' in
  let () =
    match infer_reason status with
    | Some r -> Buffer.add_string buffer r
    | _ -> ()
  in
  buffer
