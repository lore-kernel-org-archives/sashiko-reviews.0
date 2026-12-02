Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234763;
	b=3oWk8H1NJg8kJ9SFSbMjcFxUtlx2u9TUb21lCMOwrBmCiYM5ODt40Hqi6UT42Cq5Adfz
	 j1DaKdoKdVJ+lEyeSmAEjd+83pIqv7H+45z6F/t8rqmuzqRes1CWF3ufQgK7dO+QgU9kZ
	 C2s4RflBXmz5OyAgZ/RcG7wvR7AsOXxEx+SBR7fZJMefF8/ji8GctH+rfUFXX5rpur/2K
	 3jk9KVN32L7KmHV2TPBoHxd57d4emUvTupMLsy23guL4se7r/Z+gf7KaUmxEGxacmCTEg
	 KvtrBlYLJVaEQW4XdTeCwpn0KgC35KTdzNGZwCHo+ajRBQS+EqXLStFRKbFKW4jqqig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
	b=grt+KIS0nYjF2KrZHZmS288gjToSnRpxPcBrIwlBgBKAx2B+KMirxftZHwFe/0uMrO5N
	 H5P5aU12SXbEPe21tsBcgo/PR8DMZ7+9s8tDHsDFtqBgzHvDyyZ5uIPPM1zssD2Mp18PU
	 1rhtDVvh1SpRrSggfCGhYuGO+jrzVhe9GHluqXOseOEUCtU4SS4QgmoCmCgH5aLTtIAPX
	 wNLSh7xsRnL7klRxsWnobU5D3Mj1/X/qBJgbj+zGhuBI8L082DVC6FQaor6+gz0L34MfO
	 3zLgvR+QfpWtcn+IqyHdYj3GYQKzMYMgoQhw5wcYt4ESGZ7HW6aX10okCTqt1LQffNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTheRO4K;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7F7606A6A3
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7F7606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTheRO4K
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so11387754f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234759; x=1796839559; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
        b=DTheRO4KCVzee+P/2SdcTuqyt9rEr7cv/ogwuxRqz54suh1RG2qUNQ/opvgqo5GyeF
         C7FDXrmoCXCcg2cAzsvHBvj70LYcOSORUp8R7//PKL3ELsTN738L4E+VEK6zcTvcZUZY
         khJaEruM1s/vD3eb4t7KjqUzCuGsT/vAlu0bAPbwD0ifsM0AdJvrarZ/VU4of8/lQcBp
         dEB0ecvkr1vbh7TkgXfZNHa2q4aWEqKn7Tc/CYtPxt9t0tmUXBo7nuWTJE+zlS2ezIPg
         DVqTg1s36vy9qvfY0pJ5RCUyPgUpY1UE2Su0mCLuSErG3wwLfJYQOZoJQhhrle765AQt
         p2NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234759; x=1796839559;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omCcCle7DBgShFU7FoeUsMknd4p/1taA9Zh4o7zqEjo=;
        b=lUwUeEPLLlGgEe6IpzWOpYBgMQqqDSz564dRQs9pXFv12Y8gqrwf/6M9Z/6nA32g6H
         l35xbV1CZOL+fcXU6x6YfPYvqmn4eqUvH8wjNIZU0+01EuOaJVsaE9clDS1oiauQrFOU
         iSeFFkKAwMEf0EIe7ii5CyFXBXG22CpPWYz442ygf7MU1XOh7gnxXCwzSCQHhRY02953
         gVSmmFl1DQgWaL7Fy2z5IaB+bKA67QcNDV6jjaA9Lkolvl5GPW1GOLjuOHKppH0TYNJ1
         btCdd22wEULM8Q/dFwWB1KO+fFiMAKnmsF7Sa6lygc4C3mxF7sRW1kNCEPsQDLL8W3om
         WCWA==
X-Forwarded-Encrypted: i=1; AL+hErHFknXYjfQD9HsT4EsLzumkLXW8joWhIXAmOPutjAv5unrMpRt3rjOfJYqQB5IEfjkkPJjbOqcgO4u/+U2Xqj4=@lists.linux.dev
X-Gm-Message-State: APuU4Z89VCdp5WgQs8wpgmFRdwp/b2UIKoPBftPwCli0K0zc6gNIC43E
	MJxsvfjCfMNUzDPuBJgHvkvws12f8Tb/ilAcKezLh+GcJIEZOnG8eXs=
X-Gm-Gg: AZFdTZeZhzlUTgUulM4p7IkGDdXbMAWpkAxl6StZePrnQ3ssCNXqy9YKGP+YnP1IWe3
	+xTvKp5n2U24E43vmtIPf3aUcLVF3+QSEyy0HrJR3JwhLUWxkAQg5sQUa8mqCqVDAPh6dUrV/5R
	qI9RJRFQICWG21xxxLxMQraiHYWo4AVmzQMjPuYchKV2NwbRmpkzCeKS9HYYTOhT3eA/jets39d
	CUdTSjYg35OKOqSM/AgcHpVl7J8k8j5LBTaXskgLuI14M6yyCBoVeApGEt3IUtRZ2jXcORP9Kl5
	t0/idXPhycCZchUpKr3NBtQGsf4dJm4nhOu3wZMPF3heHlUx8cqLgf+NR3vyRouqgvM4Us+uYNP
	8l/DueTk+i8O8cjYaC+jJNThg4BV8k9cm1SVN0X5UVa4lPy95EjzEZCUfUSnMur3YwNTa0imE7J
	5o7nC/2UdaNWpLODnscXIR9LDGBc6Ani3cNONmWn4/fDoqjICropzZi6YvVbPfRw0y/6Gm56le1
	KFFnXSZfiw1R1uXUVTfh5ie23Xokr3Xbw7gpNMRMqayfF3oqrxZ0CQ4VdG8HDiyQhRVLGsRhc5L
	HuNkodTzqzGqdxlHjXURR8axBiyY7/w4Eg+LzSF9rpNrxochqg==
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr86932982f8f.6.1796234759013;
        Wed, 02 Dec 2026 10:05:59 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm79087460f8f.48.2026.12.02.10.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:05:58 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: Richard Weinberger <richard@nod.at>
Cc: David Woodhouse <dwmw2@infradead.org>,
	Haris Iqbal <haris.iqbal@linux.dev>,
	KaiGai Kohei <kaigai@ak.jp.nec.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v4] jffs2: free xattr refs before deleting inode cache in jffs2_do_clear_inode
Date: Wed,  2 Dec 2026 18:05:49 +0000
Message-ID: <20261202180549.4103211-1-tristan@talencesecurity.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202142230.2786265-1-tristmd@gmail.com>
References: <20261202142230.2786265-1-tristmd@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Richard,

Your helper function is a nicer approach.

I went through the same analysis after sashiko flagged v4 and reached
the same conclusion: jffs2_xattr_free_inode() frees the slab objects
immediately without obsoleting the raw_node_refs, so using it at
runtime (outside put_super) leaves stale pointers for GC to follow.
Skipping the deletion and letting jffs2_free_ino_caches() clean up at
unmount is the right fix.

Reviewed-by: Tristan Madani <tristan@talencesecurity.com>
