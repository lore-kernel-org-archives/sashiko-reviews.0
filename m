Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797664278;
	b=fIpQc2fHQeCXhAhj4VVE4hthqcsjYHmOmnOQnOdkfxDMkxPRIj8G0bzzE1YRvQPHRkh3
	 YWl72aIIJb+VUe7Ql0u4Qedig2TeeDwoyxAdkBmpSztbg5CVAvSg+gfDRsUy0HBA/GffI
	 C8WDnotTaGobunEQ2k824HHA2BxNwTF/N3WHiIvDqs215gMTaO4gGIb1K1lg+erGM3bV8
	 4LJLnsNegi/KIax7InqFiP5qQijI0AWwTayG+knir+I+2rwY3EtmNY/ln06VTehdrUNNo
	 VGVbSo3YQfbeBvI5pckYLlAbMJ9i25yKVGjBJ3u2Da2qn0XakagkK2lN14x1QmX+0Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
	b=KPGfQXrOhm0qrUkwsFAD5jC9bNHQFJnY+SlTof/PoHD0UKIQMxqKqp3G7oRld2lFZ6xx
	 Vtz2alGKmx6Z+Nktf4ilddi6kCANmshpm5jdHg68bPhxArCXxG79EGgA/LcDoIMpsCTtv
	 C3YYltzFlXu3fXbbSbF8fELJOKGgSzl34/0chxQQBPN9YOOiZXgLFBKi1MttWSbSojRXL
	 5jgpderwTKAKIvpviPNP/VknoNdbA//nEeyYvOlx3/MyAyWInetbdoSlW/QLoziDTvsBA
	 3v4Aq3SRkjgWZOVi9W2PGkNgXshC6Kup26U2ptYq9Ktk+FleI/A2wynIrxsT/rnxVLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MXo/NcJn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2BC606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 07:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXo/NcJn
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3387511a12.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 23:11:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797664276; cv=none;
        d=google.com; s=arc-20260327;
        b=eJBnzt5Lr9ljwXXWRa3LQqeH5wZTVpnmWV/iPtPwjUPKeearcL8lYo5sC2n1V8j4vT
         A7TM2e3xEfrKZsoGIyIvaOZKUqzEiAyD97dUwpaY7HtvOcsSuEfhyWw6VZw2wy4uWFPY
         HwbqG4AU6T2/3I1T0bc5cYQlDI+ZopjZRBq9LA6dwxQe4P16JLqnzBxhRzWQqHF2Vb/z
         ypJWceIrF8IA83TF9utO7SE61xtrzcI+BI1cIuH/pryShmxH1LwjVhUlgNglM9RvkM+n
         PlTS4cIdPmwN49uBDGne/QIv4mxUJ82QnexBtQm6710Hfof9Agrlkg8mcHW3vS333YAj
         21tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        fh=UL6U0euCtuBgjR+VaRz2qu5J8ArQQQLmgFoLPIbHTOA=;
        b=jU7lAsQ5ZFg8070bSp+311dElG27SdXfVfsN5eTQ194XXURaXaKvaUyMCvXyY7Ili0
         14fPxymjHe3fX09g8eeAA8mcKK3vlQSrGR81z8e+tH3B+xbbxKRZjv5CJjNIRB3vsNs0
         TnpdwStmy9t9ratYuY5DVWzooysqxRkONMdgNRUu/0QJYtaTA93zPl98xgquQcfopuGR
         0GOUWQ5SbbPrXSU6GE6Em/pHnU1hzGikfrXTYuQ+3NJ1MVo68L+rfttHROseH3B2+553
         baKMXBTULEy8/ng/snErn8JRaPqFyhfUz2LtLKFRzz0vr6CETHi4EjxYv+fvHhWBexea
         8XIA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664276; x=1798269076; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        b=MXo/NcJnHJyyhVLiBeZAtYF+6nBWKFzw5eg4xBekPxEFSiVz51oBNWPAdy1p3PXChx
         sf5ZTHwes0e3+s966Ur5fkZDLA4BQCTxOPLzmIAvPpQlGErk+EFU4JMhw48X3NTzICGY
         WqR71ZQ0DUFvmlIIbFBJX1UhvBvm1aKkCyI5UkpEuvl/9VVyRe2xlv42DMViUmWDf9jz
         Cxe51DyhGnWuazcgZ/MliT6QYCLVgSPJVmOthGVG0EaZqOImkI13yOX6YcM85nrH2uMw
         c1I7pKBl5dePbSjv9lDG6yxn3Zc2XqVrHzXgX/YIwnTJPFtyxQ9i2aFaw2Ri7AFYZTFf
         7IQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664276; x=1798269076;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        b=xguyYhH/X0fIUG4EanLs88244SEQ3oCAMS5gq+3ZufnpzgHY6gU1mg93UicuVtUiSf
         aGqeeyNVj3lEjMlsb4cI9YWlPz1wXvlNUKkBWtfALvExwygcn93tZpPNmdmZ6urikbCq
         /Owy47LN2LxE4bNMa3AJtSJOCp7ParRTIGnKf3/cSSP8EEsjkf93p+oXpaVHsRyDTqeY
         WG8MQgivSNgPo+bR697vA3hEDrZppCoOjeng5nOHTxnPMeVhi4h5lqDQvkL+asAqBKz9
         Gj/Pvusw/caFv8Tq6SpRaFEKdiRgNezGgdVVGYcoe6IizBRwvSbdnenj1eo5Erq0FlgK
         ijXA==
X-Gm-Message-State: AB4q+uEXBuErZdH21nIw9/Yp0AYrZDe7mbZLEVz+ouAypiYDqzS3Glqi
	sMhPrMUbsW2UFigLJsFGtSWit3fJKZDjDr8vmsRUIiICv7AHbXmUfBE8oW+rJ3UXbrFhaWrPGqN
	Aau7E533ZuhHnqeQGDjtAIpySCLmeF+NI8QHluxgwImFm
X-Gm-Gg: AZFdTZeKrofOwwqb0Aw2oO5af/MMK7jxVBS27MW867Hv0n+5zbSAF2gtmur8FD+oNgP
	ZTUUe8ggXtyWWaDxBUTwti7QvF9FNgA8EuS6XXl1stlhtkUSohU+WoqaW5YmZnOnsyb80QTiXEL
	ttZUgQI+ENaXgsKBmhLheaeA+ebMeroA/MJC0bxSEgE+NxUJq58Q7tYIyGikvcP2tGGBtPR5jBs
	pdzW3j9186QvuagN+MtFi2iSW3KiBetdhOxFTrD+V7q8o5AsL04zoxMtH8CRWjk+W2u/qB0mN2W
	ecSN3vz8cgkLXEnEcdnBTkQwxldypy9hHTZ3pGtRcEVhjeQk3Sv46dLhnqvESlNWV8Td2n8l1D2
	nnOmealbR3J2aNlakfzz7z5t9M3k253Ix14yWJ1uWQCVNdJhnFbprzkVCinOsjaBKQy2AsJCR/K
	4fuADyQ1IWx9QRXf7zIVHeRaaZVBXyta2smW2d
X-Received: by 2002:a05:6402:2101:b0:6b7:221c:beb with SMTP id
 4fb4d7f45d1cf-6ce5e5e9868mr310870a12.0.1797664275874; Fri, 18 Dec 2026
 23:11:15 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218225909.8647-1-realbloodik@gmail.com> <sashiko-outbox-278752@kernel.org>
In-Reply-To: <sashiko-outbox-278752@kernel.org>
From: =?UTF-8?B?0JPQtdC+0YDQs9GW0Lkg0K/QutC+0LLQtdC90LrQvg==?= <realbloodik@gmail.com>
Date: Sat, 19 Dec 2026 09:11:04 +0200
X-Gm-Features: Aa3M54oTW_nRa77dECQjCa6xQLLCGROFmqCbe7LnwsRv5WPQv_Kqx-XxuF5fViw
Message-ID: <CAJP3crWEd20zk4uaEZy+yBbeMdvOG89x+Wxzwbudz2Ze5yfH6A@mail.gmail.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, broonie@kernel.org, Vijendar.Mukunda@amd.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 19, 2026 at 01:06, sashiko-bot@kernel.org wrote:
> Is this new entry in yc_acp_quirk_table[] redundant with the earlier
> Hewlett-Packard HP 255R G10 entry?

Yes, it is redundant. My machine reports DMI_BOARD_VENDOR
"Hewlett-Packard" and DMI_PRODUCT_NAME "HP 255R 15.6 inch G10
Notebook PC", so it already matches the existing entry from
commit 00aef6b609bf ("ASoC: amd: yc: Add DMI entry for HP 255R G10
laptop"). I tested on 7.0, which does not have that entry yet.

Please drop this patch.

As that commit was merged without Cc: stable, it would be nice to
have it backported: on 7.0 the internal DMIC of this laptop does
not work without it.

Thanks,
Heorhii
