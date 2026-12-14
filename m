Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272739;
	b=QhLUTtWnmO6ona5g4y/wxmgcA4JzCT81GJSmoHy8H/XVug+gxpeW/gqEKod3DOVoEld/
	 Rrz8B7m3GMqQhQi/I5I+07UyOaq2L7lqNCf4AKSEnCt1TgWqYLwykkHI5nNolw5a/BUZ+
	 Htb9aicvgsDZDTBhIL8vs0/ayHCRq6x/V2l1gIwj55uQ6jVQ28I+wFHgDBBQiecv8uob1
	 OJ5EU1JabZJdcbTGsNtaw3mg5PJ6aX9oXKCcHuJSpKZOG/dqeAB8Y1wNTutg4L1N0jZy3
	 uimaRwahQNcZr4tvNqQqiQAD0ZHRqmHVZgG8PMmL18D41+2jCijjAFlkYT7Y33i02Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
	b=EQn7gqQ2JHnQi7PT/o+q7OaCI33J3nbwv2Ae7MOsaWyBTb7bClOagxsQZEgHX99fyysk
	 QSnbl69lvFChyak3yqaxGXXa1P87XRbDMlbVl9ZEL8KsXX3YiMLeUWOF+piQv/SC2EFAf
	 Rx5gLwdhJ+0oWXE0f/VTCgJ0b2TR+DcMsC02Ipho9Sb6fQTqsa4i+PkvAMRZ0oISmdGz4
	 /gu2S+5+YuF/tsmW9fZsCwdH95YBm78mf34Vkr3ehpKgKrDJqKJq8/W62/evSf8+B0Yhc
	 pz48Ygbg347GGi4wZZ/6GyNtQDHetyQlE3bULfeyM2PNNhpVj/YNwsY7SV49oKTFo9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZpPFvV;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB585606A332
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB585606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZpPFvV
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso15099965ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272738; x=1797877538; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
        b=JGZpPFvVHnvHbLySppFY8sVK46e5og/w9dAFMAokQ4aduIVIvPAKntZpGyDTHyx8su
         Ft2O3dd9TYR2CNevxhOClJAZgSOK20Vgkqf69pnOEBLKOcLpNW1FOfoT5Bo84lTbtp5T
         SORpegjaBPa5KJgFxVHjDqCu1AFmM/jEQKYnuV9iycbzukUZk6+UKaKBlQphPLGv/gBu
         ra2RJluhnoPTWTHZ01bQx+95FanhNFXF5kFNdqwBmRPDn7ljB7aEtfW+yMH6VIfxvg48
         wlbMZr0qHBpZmb9IRd03i1pn9ICylGgSW848/uQW9L+QfG3y4bANOXi3OFinT9EB3Wrm
         n25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272738; x=1797877538;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
        b=ei8W5hbDcCSBchSuRtYWWeZU/lrWTFRcvjfHtTWQGc6C+iIHbB+mplAH93vZJnagQD
         7Bg2ZhWwBUBNfJ/+7oh9D+bsveK80wuBWxnCbqg0Ny31XMLxQoCGjo03Mt9n4Px1hCbs
         L7HABJHaL/EAAkdArolUQVNPnZZ+OH1JU7oDr1JQgCrEuH5w2U/WNZTGy5Hj9PgddvY5
         Dkmdqzsa8U/amoZtssX7TVjM3iOMJeSnIkjzXBlNrBkI0bodfP1ErEdywuvkR4Pg+/lG
         jIIWplGhWhyrL9oqOLd6u9j5KsnKy4+lQd8TZIPU10/iFbZ+zFcWq++dWYYQ55AvCYKL
         LZjQ==
X-Forwarded-Encrypted: i=1; AL+hErH0fCxm9VPGEd7XH0GKT1OR6R+NTTABxRtsGaRO6ZSMszMpVVQXp9bF10Y3075oy7qWKNz1FyeIl6MVh/eph68=@lists.linux.dev
X-Gm-Message-State: APuU4Z8f6Ip0ZPj7gwgsw8pDB/CPbOyn7vIkPFvhPlGDpCsLcJlOhsos
	Ct20LzjySddxMpejcCW2EtMpm8mMZhia2yKeODjXkhyqoOL3fRdb09px
X-Gm-Gg: AZFdTZdF/hLSX8+aRMhB+x33lYnv4LG3qWlx4oYVN8Y24iJ1KnmX9sstZ+LXRzDPyA3
	1p++Sdh22kcPz3TdkDQLzHy8V/lfVZ41wPGuma/oRuCfUqkAJdoTRuDrtqGWCKIb2Glwt8sm7Xp
	PTD+pNf4F9eKjGGLO2VuBEk/K1J32U5O3n1A1UUldxmaGNCO5z/8PlKA3h/zMz7vrICVyHAhSCz
	C4C9uR3zT35SmzeDk3YrJsR9fLLmihojDPbqFvnZHtHCK+Ib7Zb1qUiHMYFx7EPYzM1mjtE9FqD
	/9YDGWcw9p+yVQLIvOhuXnUEDKp/zR8iJnvRBbGaiyjLel9oWhdFGqdRRxbG4/SbGW+isECAra+
	b8Rv0dZFjZIXY6schWU2M7EUcmyhIjMs2FNnzWAG6zzCHOMbtAPU6uzdBwsWaM0Llk7sJKD7U46
	N+qmlny9xioHM0+OJ1ncpvDsU+gphLhd0PbhLEXigTfzFUOzSWZ9s3qbZUYz3anI2H0Nfp17xw4
	ksBxfV6g2W6V63L0fd123xxthtBPqTBVUTE4NcPORRzbVYnMsAPq6iHL0j7zZXTnqqMOKviCFXl
	PqeASkNt1ZJNga1JVAHN/vHN9gYeI2s219+TTM3PZrDI7fJgTEir2lvrU+CjgfywF1ikJ3JmR3B
	QxCMgeGqaSMCF8BHaDXnQh3mHUPzATb3pqzKwhVqlclBbKVMJ5UpeNFlu4PYwsnMY3cv1malXhv
	bXyPKrH0A=
X-Received: by 2002:a05:6a20:7f83:b0:3fb:3d85:ef60 with SMTP id adf61e73a8af0-4234201a43bmr6215058637.60.1797272738228;
        Mon, 14 Dec 2026 10:25:38 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:37 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/5] mm/damon/core: fix 32-bit overflow in age
 conversion
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156699.69.16769554553317040833.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-2-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-2-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:39 +0800 liujinlong176@163.com wrote:

> Multiply in u64 and use div64_u64() for the division, which avoids the
> 32-bit __udivdi3 helper.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
