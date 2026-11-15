let collect_errs res errs = match res with Ok _ -> errs | Error e -> e :: errs
