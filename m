Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342701;
	b=ds37CTP6r8fsHW7k1gJ53gHkFBeMOwp2DZbz9Uzv6E9j9alMVfsPdSSCpOVEgG95LJFT
	 8mn1JA7sE45BgLPNJSgYzy07jDWgu9LwG8ooPA17ENHkAqL5Kqij2TNdtstYMxuRxg2SE
	 mR3srPAF/MibB1mgYQzhfXahozmty1TInmOOfWOyuf/aa+VMyn0E0FKmvfj2C8Ssc/Xzr
	 yKBzY9pWmh7cg1EmUGvaw+EcAGvG6AwgrSu29Lrp3nhWVxKki/tYiV9qn5XSy8+Y1GeJR
	 xSSQ761Exiylj37uKFRx8IlHWmS+h7UcjbdM4o7McwHn+lAHEO5MshtRsNfwmPKGMTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342701;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
	b=T6qHtI8U9MB03pgPxpZUoAM2V+txDi++GI39C04XGQ5b1AzR15Bi1eFVCMY4L44jv7u5
	 0No0icOuO1AIVb3g+QLNIop1f4q28Q+Mip/ZD0S4aUgVE74QUhASEgq1JUbh7przPecAA
	 l1PUvGojISoh92IPX0Q1RxndBHoTKTFguJMmCJb1iYca7nGeYFJ1ekC4ibAmIR7dGZ3aQ
	 Wdcr3vm2xDMwEl8s4BPaIMkh5HAZVWHfp8kqtT5nNig1AdjVqLp1z+A3PskArLZJ+aZss
	 2zsg9GB9s/2SXAJR+K3NW9mypBcso6G3oNCD1tUaL23nLPz+aIEECz87LfziSX1Q7mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eksWCMW2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF77F606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 00:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF77F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eksWCMW2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796342699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
	b=eksWCMW29x0ufetEnaNrGszNTgeCvqHOPTjy4HtKlndBEVVgmzFcbOeU1NJyun7WlyQji5
	L7SdDYQ0w8TmIYLutW14VZ1F3XUO2PKian6c2YWIsNG2zzEONrx9okjVEbJPoqIW8+r8mk
	JxI1t7Q+t7QRDtgIhIhd6/qPxer/HCk=
X-MC-Rep: binary re single
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-152-0KBt8r9pO2G7iBVBIXhwLA-1; Fri, 4 Dec 2026 00:04:57 +0000
X-MC-Unique: 0KBt8r9pO2G7iBVBIXhwLA-1
X-Mimecast-MFC-AGG-ID: 0KBt8r9pO2G7iBVBIXhwLA_1796342697
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-679b648598bso713594d50.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 16:04:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342697; x=1796947497;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
        b=pg69oz7lt3okHgdb65rUW9d6KN7uCYzkB4WeD11m4D/O/029D6tEP6Pvb4uAI0TMjJ
         0UetBiEtSdS96lp+LkEreceg4rcaUjcxE2FzUosltny2nerXYhLm1/T0K1y2nIhPTFNV
         Izn0smASbomL5z8/rcklSBLcCJJ/FtoyROzvXLXPhF0f+ggITJnRVBHoPOF+HA5dR8tj
         gkeI1mdh9MPrL5Jv7xogEo7JZWGFZRiSgHxxEdtcPNdzSu+eScgW4JU28yVyDavQYrIL
         nffADSY5sCH4b/DOk/Wg8QYX+CIYVwU7N0WN4GRH9jaZvDdq3OIylR9M1fN5DAetzAPl
         Pd3w==
X-Forwarded-Encrypted: i=1; AL+hErH/Nr78AI8kyIGLkItZJv3EIQe6V0XK7TYx7rhu1MWwD+TF4cOR6khHYuSHXd9VkX6wCCuPALxAjDapN5bxgnM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+JgE6NOfb0FAt1iGt7c8llP+3i1iy4uXvc93A6ajNXnWJU5qUs
	6yDynRf3R8SB3pleDXXbn/dwzayPjfnIz4s5lCLN/K1jJ/06+2NMOv/75bZTc+wpC7r+0fdPAm9
	mEPc3e+gHCi/p6yF6/rgCcQzSB59lw+xkS+Ykk6jn4eSuRAjO9vjzD5ZeSpb3OK1VXPsisqkGAO
	+n6wCtNuVSMO1P7sOOkwl1n2BXnAJp6p/xKAL5Tv1q8VuP
X-Gm-Gg: AZFdTZcdMoUuztUvBq5IL5AZFmVkodSNTHchoqi8mc3giXCsE8KS9T5sV/YYBVxJeTR
	s6xfVNpGyQnmFx96vTnEQ0moqP1B76sWwqTLrqg73ZLAW+auUqq2+b3vf+Rov1RuNd5VpHIqKcf
	jWHENJCtHRWBJoixaG9rmn/mdxdJ4upStxv7DYnEm2Kpr806zuAsshkkV0PRmjZGJIwzLknCWou
	/zlOXWyMTIXBY3+uajhngMrEnSVXultx0xRYZxvL1wnhg==
X-Received: by 2002:a05:690e:169f:b0:67d:b6d4:444 with SMTP id 956f58d0204a3-67f7242cecbmr263840d50.34.1796342697172;
        Thu, 03 Dec 2026 16:04:57 -0800 (PST)
X-Received: by 2002:a05:690e:169f:b0:67d:b6d4:444 with SMTP id
 956f58d0204a3-67f7242cecbmr263816d50.34.1796342696625; Thu, 03 Dec 2026
 16:04:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179632380570.3852104.9882872917590234700@skku.edu>
In-Reply-To: <179632380570.3852104.9882872917590234700@skku.edu>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 4 Dec 2026 01:04:45 +0100
X-Gm-Features: Aa3M54qsmAq1HHodAOcGklhTZy5VlhCFCPgqSp9FfF5VG30_oEcxF42iFA7SZ2s
Message-ID: <CAHc6FU5Oqp5daz5FamOJ=MiCAX2n65FgTXJLid9W03SAa=20TQ@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: validate log descriptor tag counts during replay
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>, 
	sashiko-reviews@lists.linux.dev, gfs2@lists.linux.dev, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RU5nWh0GNtuSrVblh1jVzss9VXdX9NZpW5Iu1yurNBQ_1796342697
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Hello,

On Thu, 3 Dec 2026 at 20:52, Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> Journal replay trusts ld_data1 as the number of metadata or journaled-data
> tags stored after a log descriptor. A corrupt journal can advertise more
> tags than fit in the descriptor block, making the replay scanners read
> beyond the buffer.
>
> Validate the format-specific tag capacity and the exact descriptor length
> before the replay-pass check. Besides protecting the tag scan in pass 1,
> this prevents pass 0 from advancing with an invalid or zero ld_length.

I see where you're going. Shouldn't revoke_lo_scan_elements() receive
similar consistency checks even if it doesn't overrun any buffers?

Thanks,
Andreas

> Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
> Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Perform the length checks in pass 0 as well as pass 1, as suggested by
>   the Sashiko review.
> - Add the introducing commit for databuf_lo_scan_elements() to Fixes.
>
> v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.
>
>  fs/gfs2/lops.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
> index 657edd406dd1..61cc39db4437 100644
> --- a/fs/gfs2/lops.c
> +++ b/fs/gfs2/lops.c
> @@ -790,7 +790,12 @@ static int buf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>         u64 blkno;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +               return 0;
> +       if (blks > buf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
> @@ -1000,13 +1005,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>                                     __be64 *ptr, int pass)
>  {
>         struct gfs2_glock *gl = gfs2_inode_glock(jd->jd_inode);
> +       struct gfs2_sbd *sdp = GFS2_SB(jd->jd_inode);
>         unsigned int blks = be32_to_cpu(ld->ld_data1);
>         struct buffer_head *bh_log, *bh_ip;
>         u64 blkno;
>         u64 esc;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +               return 0;
> +       if (blks > databuf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
> --
> 2.43.0
>
