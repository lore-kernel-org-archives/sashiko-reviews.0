Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797486274;
	b=qKi2DRP1Ummn8w9rDw2VSX243JToiiI3QXaByW7JOjfGrNpzrMlSbs3oPV33ywe5edQy
	 qqTaVuUVZJRp8RbCkuR1/iwmAA7Ntg85H/ty37mMiB0YHo1ZP9nWCHvfjxhOvJbCVBQl7
	 NRJQPtpD1rJEChzbCkIGTha9izy2+KQvDyCvlw3Uo1ZAt6yhHXF4hN1kgcB1eq7FSr53e
	 jkQKh416+S55mfR0/t8XoUuYnKP01THl6gSTICmL9bYXbgbu2VJeIHNmcwItV6U7fNgeR
	 EG84OaHqLBS9GmrmpmDGh4e9b5YcmrS7hG4pXWzAWxnkE6t6skEn/SV8RDHMlr9Ym/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
	b=iaC6cUJW0QM5QY5p2YZaFXH4TiYvPcdWM/8MXIGTFOve+k/hGcREXtocUvQQq0O5tlyB
	 NZxv0LQS1UQet5pSzvP8Cdi1WHJgw7ClGdI6Bvp7DIM5lW5k5XaYFlvejp0jmQkWUuTC7
	 /Nb4JyxwUCZw4m7s46VETPx/pOznZ4PA8Y0e20a0AHbw9c0rl0koG59h3d+b/pS/On5YT
	 mLoTHa9KgpWDJgl+frTYoKd3qRO2oLdpbppENuEqiUG/U/PT4ywY7rXOcFQQLTcz1lzAX
	 ci7zMPqVfRNDn2TekBkL1fYGZV0DHSxi0NpRBZoqp1lRjFexdN3pE62EqK9xnbTic6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0msn/HXa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0F0606A320
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 05:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0F0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0msn/HXa
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso529795eec.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 21:44:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797486273; cv=none;
        d=google.com; s=arc-20260327;
        b=bm12G1NN2xvH6aSxT/G4FhbjicTVDSLW/tF1i+UBfggtQgzdbKtvFwLr4+EYseOnHE
         yzy9pAUhP08aRyJvQbsvP8AQSMp5UPmDPE5QpREBqol09Bw4hZ1uz74cOF2Hovg7pTb1
         fKCMLYl5EdzYtZaCBs4NyjZfDdEH+hfjQxx1BTYD/uizMwTPxIqdWT48cKI0rCAwdZmG
         rmh7fDwmeHWAJ80q27Naz6Pf6dHi3bZhbBEHFEeqCB94VD5tP1Lqb6MUCYwBG8nXKDE6
         LmUJ6frb2ACrX+cAUEEUQB61fGrABIn+afqLC5jwUYYbDqveHtHYMiOb5s9Q6A+FAyqx
         NA5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=ItV6N0rOtqg6H0YJ5uArEeiVmVpK6quPxcyrkWWJ9iglZJdLtYbRFgyZ60ulyh0jk6
         S0ug9NoIXpWv2J166150iJ7ell+NQkuLcJOaGziSRkTQ+nwMDGk7007+Ifkqxa2dHiNm
         PT+edpua2O/88gy1UQEvHixteN9zJbw09elAqjATFS6h2GvfGbnUs783ZH3u9osD61y6
         ThjkISHeI6plEtRH5Y0TZLDBiSQs16Nm29U+v5BAxp8kjU4n+frmnTYjGpIVOQPIPrJw
         FVfXChOFz5XmYrIKE2vL3G5W2lAxUmERRByGXWMsYvLqFVcIMS5ImuKOriJKlLEsEUNG
         OXVQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486273; x=1798091073; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
        b=0msn/HXaRbseNjKpPKDHOR/JGPMV6Xnd4r5Whug++BjxVnqjAl0hk+T3bhVwiOzvwo
         Wnn8XRgFvBua/IApnyi4SB0ZTaoOMqVLUr3msclsImhHGH36S6zgwjyfchoM7kJ6SL3M
         zfc1hAqeIgGVlv0oAQ7sDoyfROh7IFkiNaxW7tz5m2/+BbqKa0Vvwts2qY56i57Mksdg
         LyKBkg/JI4D7sgQx1imJYs2R24GutYltj9dLyrT7C24/r+33oQne9N20Cq6ZMvllqWLK
         W/0AjTBy+KJqili6nCVxONgcilBc+l15CZWENvFTglFcc4NCABUWagCHd/FdH0RVY5W5
         7kyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486273; x=1798091073;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=teyhQOauZts1AIhzg/tNFGj6eOhk0LBxOijlMrzue9w=;
        b=1QRyyADlH00wuARnF8gCQJxeiJCxd0eK00LpVSXf9RdgTJEKBhBUjCFFRakiNzjOQ+
         gcvwvqQX74VTYTBOXXSTEQETMknI9tuSD7Z6NOwCB7Sc23ivczsyfntQIZeDDUpEzEnO
         MrRrWAcr/cQSTZXyYC2Igvtr/MfZNxuL7+A3V+zjq54rq0esUr7vtSd2kArJzCpMmlRj
         giceogFHgPbkOp45ZzWnXvU7kqavmdfwjoHGRijfAzejhGikEyTTjjd+IHemk5cWafRD
         TwmsO64HIBPFv2Zkc4wqCqBqpg/gP3J1eCmKVcqxGecyGSyTr9VwXWaEYcBs5WoOH/x9
         i8zw==
X-Gm-Message-State: AB4q+uGqOU2ZyM/AIdCpgPhZg02iqxNc1AkKAVSkVnTQrj1z2a0A2lxs
	7+N9bkgSD8bD1bJ38YasYw0J49KDzpUtfcyoYIUcT9dgEU8GnyWnZT/q/tkfUa8BSmQ8cWq1vD7
	kn3yxDYKRsQVGhqgyVuvTRoDePA+1KjFANQ1E
X-Gm-Gg: AZFdTZeFZvbt/mkTAFPwdi98wci7OQx5ycXclrj/kWq/PFeUS+ONTS8jUg6Nr8EE18S
	rjb71i0ij7l3hA++CWwNqVjszm2jHcx4WODs4tjo2uiG4wVAi+SdVM475aYOg9CjjOTYY1LWavI
	msoek/qc1lX6PLL7nmYfAJ5EW2foOPvVxZqPBXOVDo/zP5i7rJ/6X04MvZWmgS685oEilXq/M2a
	taKY+axOu+78Sjgz31otFXUZsmbTwXA381w5t9gXAT75efN4sw3ZH9Rig9zfRAEaiq9IpCtT9i0
	7OI2l5Px5pmWoTZn8Z90Q9TtusoITRXdd0ig7d7QYVOQ+LLSoNmkZoqVL+56WjzwQbpwWIajmZP
	LWafdVeWWSzJW2hrypc1ffIgv2jBcfajPHt0E8JJyHWhmkWexcFX+n+Aw4Q==
X-Received: by 2002:a05:7301:5781:b0:386:aff0:6109 with SMTP id
 5a478bee46e88-38a72209d79mr760281eec.2.1797486273131; Wed, 16 Dec 2026
 21:44:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217042818.923959-1-sakamotopika@gmail.com>
 <20261217042818.923959-2-sakamotopika@gmail.com> <sashiko-outbox-274473@kernel.org>
 <CAB7hY0qwxaHc-9uU7OJaARdzguVBv5kfLDtOzkPpmUWi2gzX-Q@mail.gmail.com>
In-Reply-To: <CAB7hY0qwxaHc-9uU7OJaARdzguVBv5kfLDtOzkPpmUWi2gzX-Q@mail.gmail.com>
From: =?UTF-8?B?6Z+p5qCL?= <sakamotopika@gmail.com>
Date: Thu, 17 Dec 2026 13:44:21 +0800
X-Gm-Features: Aa3M54pEmAyJyAhVzUG0f_UxNeZDNNutg2dJevJxg9rBjTa0tbBqgbmY8F4vyWw
Message-ID: <CAB7hY0qZj6JMG1U-692NSg_QTk=tH3AV-wTQ3sPfi7EW871y8Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] perf s390-cpumsf: Drop queued AUX buffers after
 each scan
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. I tested two scans of the same synthetic
indexed CPU-MSF file on x86. Both the baseline and v3 processed
AUXTRACE_INFO on each scan and produced the same sample counts. Both
also left the old decoder=E2=80=99s log fd open and truncated the log when =
the
second decoder reopened it. That behavior predates v3. I=E2=80=99d keep thi=
s
series focused on Bugzilla #216995: drop queued AUX buffers before
unmapping the file at reader exit, and handle the decoder replacement
issue separately.


=E9=9F=A9=E6=A0=8B <sakamotopika@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8817=E6=97=A5=E5=91=A8=E5=9B=9B 13:41=E5=86=99=E9=81=93=EF=BC=9A
>
> Thanks for the review. I tested two scans of the same synthetic indexed C=
PU-MSF file on x86. Both the baseline and v3 processed AUXTRACE_INFO on eac=
h scan and produced the same sample counts. Both also left the old decoder=
=E2=80=99s log fd open and truncated the log when the second decoder reopen=
ed it. That behavior predates v3. I=E2=80=99d keep this series focused on B=
ugzilla #216995: drop queued AUX buffers before unmapping the file at reade=
r exit, and handle the decoder replacement issue separately.
>
> <sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=
=91=A8=E5=9B=9B 12:41=E5=86=99=E9=81=93=EF=BC=9A
>>
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] perf s390-cpumsf: re-scan overwrites session->auxtrace and
>>   leaks logs
>> - [Low] perf s390-cpumsf: missing Fixes tag for 33d9e1832e52 in
>>   free_events()
>> --
>>
>> commit 37da993daaea649ef90f941e8618280adc29e3bc
>> Author: dong.hd <sakamotopika@gmail.com>
>>
>> > perf s390-cpumsf: Drop queued AUX buffers after each scan
>> >
>> > When the reader maps the entire file, queued AUX buffers can point
>> > directly into that mapping. The s390 CPU-MSF decoder retains pending
>> > buffers until session teardown. Unmapping the file at reader exit
>> > would leave those buffers pointing into the old mapping.
>> >
>> > Drop the buffers in free_events(), before the reader releases its
>> > mapping. Clear the current buffer pointer and reset the heap and queue
>> > state so the next scan starts with empty queues.
>> >
>> > Keep the per-queue log streams open until session teardown. Reopening
>> > the sample and counter logs with "w" would truncate them. Since the
>> > private queue object is reused, refresh its CPU at each queue setup.
>> >
>> > Signed-off-by: dong.hd <sakamotopika@gmail.com>
>>
>> [Severity: Low]
>> This fixes the empty s390_cpumsf_free_events() stub introduced in commit
>> 33d9e1832e52 ("perf report: Add GUI report support for s390 auxiliary tr=
ace").
>> Should this include:
>>
>>   Fixes: 33d9e1832e52 ("perf report: Add GUI report support for s390 aux=
iliary trace")
>>
>> > diff --git a/tools/perf/util/s390-cpumsf.c b/tools/perf/util/s390-cpum=
sf.c
>> > index c17dbe232c54e..809bc73245545 100644
>> > --- a/tools/perf/util/s390-cpumsf.c
>> > +++ b/tools/perf/util/s390-cpumsf.c
>>
>> [ ... ]
>>
>> > @@ -995,8 +992,34 @@ s390_cpumsf_process_auxtrace_event(struct perf_se=
ssion *session,
>> >       return 0;
>> >  }
>> >
>> > -static void s390_cpumsf_free_events(struct perf_session *session __ma=
ybe_unused)
>> > +static void s390_cpumsf_free_events(struct perf_session *session)
>> >  {
>> > +     struct s390_cpumsf *sf =3D container_of(session->auxtrace, struc=
t s390_cpumsf, auxtrace);
>> > +     struct auxtrace_queues *queues =3D &sf->queues;
>> > +     unsigned int i;
>> > +
>> > +     auxtrace_heap__free(&sf->heap);
>> > +     for (i =3D 0; i < queues->nr_queues; i++) {
>> > +             struct auxtrace_queue *queue =3D &queues->queue_array[i]=
;
>> > +             struct s390_cpumsf_queue *sfq =3D queue->priv;
>> > +             struct auxtrace_buffer *buffer, *tmp;
>> > +
>> > +             /*
>> > +              * Drop buffers that may point into the reader's mapping=
, but
>> > +              * keep sfq: reopening its logs on the next scan would t=
runcate them.
>> > +              */
>> > +             if (sfq)
>> > +                     sfq->buffer =3D NULL;
>> > +             list_for_each_entry_safe(buffer, tmp, &queue->head, list=
) {
>> > +                     list_del_init(&buffer->list);
>> > +                     auxtrace_buffer__free(buffer);
>> > +             }
>> > +             queue->set =3D false;
>> > +     }
>> > +     queues->new_data =3D false;
>> > +     queues->populated =3D false;
>> > +     queues->next_buffer_nr =3D 0;
>> > +     sf->data_queued =3D false;
>> >  }
>>
>> [Severity: Medium]
>> Can a second perf_session__process_events() scan overwrite session->auxt=
race
>> and leak the retained struct s390_cpumsf and open log streams?
>>
>> When a session is scanned again (for example via perf.session.process_ev=
ents()
>> in tools/perf/util/python.c), __perf_session__process_events() re-encoun=
ters
>> PERF_RECORD_AUXTRACE_INFO and calls s390_cpumsf_process_auxtrace_info().
>>
>> That function does not check whether session->auxtrace is already set, s=
o it
>> allocates a new decoder and overwrites session->auxtrace.  This leaks th=
e
>> retained sf, sfq objects, and open log streams while reopening the log f=
iles
>> with "w" and truncating them.
>>
>> If a later scan reuses sf without re-processing PERF_RECORD_AUXTRACE_INF=
O,
>> clearing sf->data_queued and queues->populated without re-running
>> auxtrace_queues__process_index() drops index pre-queuing and leaves trai=
ling
>> auxtrace records undecoded because s390_cpumsf_flush() is a no-op.
>>
>> --
>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217042818.9=
23959-1-sakamotopika@gmail.com?part=3D1
