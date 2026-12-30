awk -F'\\t' 'NR > 1 {
     mon=substr($4, 1, 4) "-" substr($4, 5, 2);
     #print $4, "->", mon;
     users[mon]++;
     if ($6 > 30) user_retained[mon]++;
}
END {
    print "first_edit_month,users_this_month,users_retained,retention_percent";
    for (mon in users)
        printf("%s,%d,%d,%f\n", mon,
               users[mon], user_retained[mon],
               (user_retained[mon]/users[mon]*100));
}' | sort
