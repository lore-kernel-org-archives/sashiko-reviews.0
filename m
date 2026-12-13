Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175530;
	b=FmEfkfMehK5pAO+bYHaCiCGlps2twetJZwbDkwtCIdGotHGznY3IiNpQBAzw10qywjfc
	 YaiTiXhyReGkC2DxLdXUC5TN1avL5snhBVsdoUsytDd+OL+6lqlfktt9OrGsa4AN5YqKD
	 zeHTW5IG1UW97Nf9OUWPPAKvDWW82U25TXmCgDyOpSKVQBZt1dGZH26/tC+D8fedqp8M+
	 IKPpHDX77N0Du/dXu5Fz3Qb1VaCs1RBHGtQwDQVlc1EmeOwlZmU7Z2cu4uf5tFp1J1TMv
	 kQM0TunUZ2IU1Ou42TadP2ExTTsaJCqvURqGAhb+Qes9yNpwZICXM7qsWBKt1DVbb7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=auadE362zRAVADUPnh0gkueLuLz/nq/9240H68khucgGAhOPJXp8ngQgicQoKxaIVdPT
	 a6lX8GcCClp7jxYgaTlZg9NMz1umnzQ+K8SP+wxEvp19xFIGIITSBNkcGhQSOUrqGMkjw
	 RLmjRxImQbhvoVDxpSdpyqcYFHHtr+n/A11MWUEncRAKvyeijpFl/B9D6SLOMTyIlD90z
	 tvoVft/QVmdzDexa+KBu67c1Cvl4ufaXMMpIDIxFJI219djnC+pnkW8vDQOt1So7ScvwM
	 NpSK9kR87sxfMPEiQ0cAf+N8bEoC73wZZwRmGTsGXTzuxPlPjxr8pfMuilsx8zAlrDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD80D606A330
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD80D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4e5c8b3facaso633587b6e.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=TabGM49Q+yBb1DRXlI564rT5VPbCZ72c+z4D8xVaDC0XL9JR/oJoFFrgW9vhlgYO0c
         7gRnnxtU3la0hrkHNVuA/AkfY+PRXTPpxQZjl/pqC8wnnZNkRtNqxop7pxfMFu69YEQM
         zo496HdtMaoIjBG4EFr/kP1xYPOhpUYuzMo+iX9gvzXFjG0i6NDmlDEQ7xu1XQqO3ccW
         LuCVjExomKq3/JHWgjvv6StXz8TtoqDR3LoJEgAdkPcHVOVtcVGCZlaDYnmtZwPoQ5sb
         BmPjLbc72xy9Qt/5YrjAptO6jmDprYadPdWAWd0+aUxTA4h2X/eXZxZdeWUdwND4aCeW
         6mMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=DnnTz4S41KHAI3+PIyJc+uVrdeU7x+o6xKMnVeDdPRg=;
        b=RkJfvgjFEn5MVGvju4AmaW7MIwW8DvVRUtzKH72Oe74ivFJzeXxmwKedlVxUf+EyBA
         mPFUEDq069CMwJm2OMOYpdGeKFq83ymRPXqCXYnbFyTZzS8uue0sQZx5tp4aAk2BsIcu
         CLjOe2TEX/YsjZWdF4hqao0ma+V3F/gKa6Zol0U79dhWrJvaD6+jX6DWNmeMrZiftAha
         /CKoOn8TX++uq0CORJUqph0dSdAxSilSqGSYl1/3YnDiTjakvdpI4GfeoS+ieJR/wgiM
         yuNDWPZSZdThLwZhQRezcdJBBqWdByJbZQnULjJmjX7TZrdsyxaJRphdAxdzZYP+7v6e
         +bcw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=lXrnFwZZzmIPSY0y/Jv7kvwBXkGfXj7tDiHBgNXw3Kfc9AJKzfLtFrycM0w2z7s5td
         OebbAObpolwS3aDyoc/uL+fPoUDVbJ191KWJJjSxHa2maYBUzc5i9v0ZYvMpJHlcFl8/
         EaKeG1lu8bbKwfFN89t0wKTeVr0cQpgk8lxcVS3H+0bC80vmgsTT5svwrAfHDibf7vNW
         3UiIFg1SCzS+SxR8M7ju0UrRKPO5C1oehrKaiNZarN6iSuSq4CvzwVBUJIk+FxLcnGFI
         yQ2/9jlQnPdPd/JAvAFVIUZfhFFJmoCZDPuSWMWRi8o81cK6m33Ac8UJnQuAIaH+VY2y
         3TIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=kuL0RU8Qptwwqh6X/diVT9stDobiGh+JODjlbbr3/VcjGr/aKa6u/tvwAAdXwVB2N+
         58YyYcOsUCk/FXU2HoCMtHTC3irSI4TVBWDpKpuYn8LkKfag/IurE+NTI0l9y3Z7IsLa
         Edn77AZdCaj8dhdcIHd2dDYROH/wd5cejlFYWTwmbmiZGudym5sXT8RMmiYGLY3Tr/2G
         E3FswfC0GOkpEYR0sXhW+InhBoK3YJNo4kqcAp31o/TRdiRDabED66ddLnYE9UnKf9gf
         qHDv0sG9eAgnuzK+mWrztqGAO+QLMNLaR8gdyHvK1IjOXkY6Oa2EDX2dMqFa5Un72YvQ
         v/Rg==
X-Gm-Message-State: APuU4Z/qVDHFTBcndXcJgmORqpTlSGBzIrFCYw8xKCbmJsziE0u0ydyN
	dxT7gwVP+SWP+qjL8jdoZEb6YgQNQb972pUjXTAaCk+4BjflnnbnG/x8XdE4+tR+1h+vveWKp9T
	JoYR1+j67chNuKHAiSnMH5P8o0xOIpCu3cjr1M8S/AC2ad1hBJ6bfjrpzijgHQUK8
X-Gm-Gg: AZFdTZczu32sLQubJbUbrEziXgvv3pSArdebmCSfumQ7MU0iMV4r08S+wvph/SqUs9R
	jOopPMmb1JbUB6JmsPF0ya1lJ6HmGJUVeu2xOav4Mb9i7ARTOyL22ZEa9QWGiyn/emoQga/Aoug
	5N/dsgQGZHrCsaYiuu16tw9GkM9qR4ZIK9s7M/9JlM3KhrmltUfHK4NB6HCqS+ZVaYBr4c3+6J9
	8WvlQUi7J7k7cKi2iRpXYRU9YGT5689K4YpplOgINPhCckAjFD9qvEHt5fn1Hja8eetRhY3zZIc
	nR0no0q+QPng90ae0UvO6/j3hiqPz/vPtvdpLj+hvRHwUpRR+mlwZ84u8VZCKy7RJzMUHcam3l8
	H+DPasejfF54rnPTglvpz8n28gZOeC9qjIXxGVZCbAV3m5F1e4lXSpneY
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
