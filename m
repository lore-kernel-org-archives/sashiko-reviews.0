Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381020;
	b=23ww27Fw4il7itiQEJcVxpQACVnuLuJRfuxIWq4Erzw/xZULEZLbbfPmMv2XUyOWszVO
	 Bikvz72/f20W7gyGkY3SQF6wd6UkYVInh1uVNBnqHc9xwi3TKZBt4uqX9CPECBKSaORdz
	 VELhB3J1c8yHiEHLpuY/lCYAS78Lze+fwk4HUd8kCxVTiSA+E2qX+nIYJGhPxR0vuZoBk
	 OqZ6UB2N89aU3o8B+0mR38Xd06Bs51j+MX4rokP3RCLIdVm5mU0p6WhbViE0SVsqBN5uS
	 dKP2HtjO/f5DqlP/2DdqE430CRncAVKRdblunxw/oE8fEoS5D6XZ2tZG2epIUgj4eWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pi3dpP9/2DeK7DrtZ98w4sqabJao3oLaewrb9n4rki4=;
	b=OjdGx6AIjlqB21y9gAT9hreT9m2zXWV0VD6sofgD1LHQGKgKsHuxfj85MZ4Q4bsXq5aS
	 LUc6qESxF8WVCproxa8l8TXjHg2WX0Zz/vLgUGQkjuivGpF12BWUwQLV04dHXDQS07red
	 Jy1CriHV9qN4WJNSg9DUk0vzmFwDrrPUJMMycnNUXHL1u+DTpHqEY55NkQbuRV/3UrcpO
	 IcNW/TTELSN56W+VKS4IOqnMeZQ9RNp09y88keF1DqCeqhqJxpROZFX2ItriZZR47135c
	 2/b2CXX0gOtX9q1u6ED3M08tUjJJuW3JJwMIzMo85RGCjXdNW8jU9Ogkpat1v94dLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DTuV/omB";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D65606A339
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D65606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTuV/omB
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so328683b3a.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381019; x=1796985819; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pi3dpP9/2DeK7DrtZ98w4sqabJao3oLaewrb9n4rki4=;
        b=DTuV/omBHOcMCarSZ5cfM9GC1ZzgBMe/XPicxgcWMS3667rOw9JYVahs40NBkCUbup
         zvgoqgXDZWUlxZh+gORDe4feHmbwKkAgXhCJh/OlVeH+cagN0vAxdbh9Tn3Q05v7YmSd
         y6bmmIn1UAravwuMU+QFu0oUr2j4cOGjMpwHVFoWKaRaCaJAomEwAHP9lmVW2Y5ErQaP
         tLozXNxI1HQboqlQkkdqEnTVA8jqHOKKqXKh43tgMfwuHajSanrkLzvs8sbCgcuZgSM6
         FZlHhBiua7NFpautJAWx67LtLTtJdyjYyxdlpJosk/TVticnUZlqS4fxolSJQheoWaq8
         +weQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381019; x=1796985819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pi3dpP9/2DeK7DrtZ98w4sqabJao3oLaewrb9n4rki4=;
        b=IqzFG+8fzH5Qe307dSGWYSFsFTztdqbzHPXFRGH7yBhSqW0GP09IV98iwmKMMOWE+r
         +YyNs+HiB/SgWq3qVkjnazKp8yoZuGTF3OhooSPkZiTBtz6FZ6LyL+BQJDCSTC38xvMm
         cPwo5DxFF7DyVAAzyCeq7kPsV+K/pvKeCe+w88Qsy/hLKbKDmIATEZqWXNjH/oEHy8Wh
         wr/g8kmjWuPI6oIvO9PaOVT1Z2OE8P6BakFk/vQ91Es8KCtUhskHQHhqg2oc3Ev7Lx1P
         H5LzXrwcJy49V1stLv2le3X8SO76UGG40R5qDGP9gsttm1ghtczqItTeLLLporf1xP5O
         x93Q==
X-Forwarded-Encrypted: i=1; AL+hErEN5kjYkVi7eie6OeSZK+oJxMuxogIftE59OubThsnSt1zfQSwUTPa6W4Mkza31LCBPbTYgwanBr9cF2GNtH9A=@lists.linux.dev
X-Gm-Message-State: APuU4Z9RAigzFsGA9kthFbOWcHgsy2oUPGk/GmGdxnBQYKeS5Bd2OVFL
	ocEFE7KVos6w2Sz7Plytq84r4W0sglt+cVum3gMc8NPbz63GTyEtSi7k
X-Gm-Gg: AZFdTZesEI+HVZsF5P/gxpQVAqfn2RlCxTTsaQxsVrl3P/oyZ1j816jmEXirivbbrnC
	oenlJYw6rt5C0E1FRdrusVaPw6i7/viNdBFDP6NvpUmlEsXNuOYxly0FAq1CnOVWBuWNlnfDz/p
	8Q+KW6qzNyH5AGiSas7eBgaXwOJsVtqc0iCVYiLGzibYW/A4HGVMcERM9TbBkp8l3Yw7+Fur+0w
	1qvvxtha0DwMZnVB4S4rblN8GtE8t13AsvL1OX1YpiWq4zc3J3C35KQdYj5WECnqIkqRRFPlL/i
	Z0SE3oOe8aH7B+oC9EfUESJtyTUSP4uvWXuZejBonLgwMDl9/o9dWkReZZYUbiqFAdYpJk/cRIB
	fF71gdHQwGThPBmzSmMovQZUrOE5jzdBsso6a+N6PCxgSCE8bWI8yds+dE77uW4n3YZG+R7SUKH
	coX4vRVDdFjxGKM3QZN7UGNZ+91qufk9gaRbJM99/+S5qpcjq1UPq5Lpj3S6/4/gCTXyNHf46vl
	j3gsKRXB/pIv0aQL+vl7IcUXSyBMme8qICxp9gR8ikyEps7XA3aIVeDBKHH6y+cOzT8Lf+2ooLU
	xXRoPIinMQk/EnO0ybgvp60=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr1336923a91.39.1796381019395;
        Fri, 04 Dec 2026 02:43:39 -0800 (PST)
Received: from localhost ([69.63.205.27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237b8355sm1084194a12.18.2026.12.04.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:39 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: gang.yan@linux.dev
Cc: Geliang Tang <geliang@kernel.org>,
	MPTCP Linux <mptcp@lists.linux.dev>,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH mptcp-net] mptcp: check app-limited status on subflow sends
Date: Fri,  4 Dec 2026 10:43:36 +0000
Message-ID: <20261204104336.3774965-1-llleigoing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
References: <20261204020611.3657002-1-llleigoing@gmail.com> <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Gang,

On Fri, 04 Dec 2026 09:08:29 +0000, gang.yan@linux.dev wrote:
> It seems to address the same issue like a recent patch from Geliang [1]. Right?
>
> If so, could you plase test your scenario based on Geliang's patch, share your
> test results on that thread, and add your Tested-by tag if it works for you.

Yes, it is the same issue, sorry I missed Geliang's patch!

I tested Geliang's patch [1] with our MPTCP + BBR scenario (as well as
the rwnd-limited bulk case Sashiko pointed out on mine) and it works
well. Please mark my patch as Superseded.

[1] https://lore.kernel.org/mptcp/4fc318fc6b3764ff8ff0547f7a9d69ff707fa3b1.1796308130.git.geliang@kernel.org/

Thanks,
Lin
