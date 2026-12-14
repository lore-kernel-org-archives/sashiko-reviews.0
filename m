Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272901;
	b=LRqo8GZfIpW6mS455kKkcrlWvuQPcKXLc1U0mjpNWonChNP/GDSDQAxxCt2svnSAShiY
	 8h6RB9p+GKAlN5jy+pwd9WybY6AujHaagPMbEHvzMHDSiqoQoEolfpXBNA+p8gXLE+NQr
	 D0kLrMarSekxcFAfE/eo/Hu+mA5J/nqT/A9aDQG4fdIPyIcTqdbZ7ma6AKGBXskfOstxI
	 4SQYkiAPjA4oQOcQqr9JeBfqn79RfqIt6h3iaKtl2qDG6Ylv1ydA0UQzfg3RaCCLsL7G+
	 zjDS5Mw5Q2yGJjAvMd/lWdDe8cMENv+pYpdxTqfr6Ry8TXqKfRtviNu/dkYxZ4IuD1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
	b=ngoGOz3FuNmmreU0A2HMVTUy9Zp23/HUY4luEpQObWr7ettti3oDXTV9gVgBU8VaY8M7
	 ET2M5zrlgfwRjqAjFuvD7NGrvMmLt18XOJ4eIurOgXOJiQBLXqPNkRA9CjLv5tjLJuA+g
	 G1Tqm7amp6fJdnnndwO7Z4lLDHNPkBQgCoM4ME92QjikRDw4PxXy0ZiFaAYFF4st4+A5M
	 UEO4s9l+JBfqoZBTp2jvrSR2YiPKb+dKV1P4OJqgDr0Qww07IoE8DlTFZW0mDTR5YnQcU
	 vL3F9XCOOCha0PGPr9t1v9YI55jSW6f/MyG5JMTeEy0pQVBGNSTQ0PZruejk1NJ8V2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=greAqft1;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F39606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=greAqft1
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso266383a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272901; x=1797877701; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=greAqft1xXTGtm5ZVwfl8dEQxs91cKW9kxZwbqlrGAmSouBHKKpMblKlC+CMWTrTrz
         WPDW4J1RQQ6SDJV0N/UGBM31FrABsalBBNnkyk3MAgpHPLHwLTvbs/uwF8aQBU06cG+z
         6Z3onmy37xVvuEw/1uoJOkmoO+763dnk1B8+q99rs3q4oragDFEno/Q2ztUeiGrKGS+3
         9+qbIhxW33IQZSlAr4JxCeFJKM4mVj/hqFo8O3D9hgrnUFX1r2Pu5xLnA3Zl85s3/hG5
         r/mcKNM4SOrtqbCdk7dfqyAVr1P1BFhN0gLJqiNOV0/WelNKi1Sox/mIMMq8SpCGQzZC
         VRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272901; x=1797877701;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=pK6eHLR5Sq6Wefa43+YmB71KQPGMZ/H/If0LBcmGWdebG8H1rha12SPfgFlKcbVCqU
         EgZOADcX40xVo0vWgn+2908fmfMl2GYr1Fqtn9oV4Xo6kjVP4uwroStf1YOBY+yHvJyM
         FM3UjugN6iakk/SiAPY3S1gWGxPfoR1xFzpkbtPfI18wHNEatuBxXtwk1m0Mih965WIP
         HOpTvNkWnxpNBDN5fpdn0/t3/lFtMnjYoBM44LV8ZrX/5TPFRKtUaHmIcYmG/gK8IjNb
         WniYhmda8LFigUYWqzX2pdgT5SpIeihQyD4NQnJfi65O/3MHPcTyO9SrXeX4GCJBiuIU
         8+Aw==
X-Forwarded-Encrypted: i=1; AL+hErHt6rMngdAFjLUf4qX/L0x/fWFRmUBH8tvBEqvgIQ+pBHFN3+v24NW8dhJAkzxc0nQ9WtTGaP0WI+tKHWImdXo=@lists.linux.dev
X-Gm-Message-State: APuU4Z/YgkVTIz/vXEW74JPni77g86ha6dCLzXcJM9JV3ZiKuocduLya
	xJfAVh9SxcJJgJ9+UlRqa9rOfd0VPI1sSlFHd7ibE6s13w2kn/UcTRBm
X-Gm-Gg: AZFdTZd9+XHdobdIFDexlbi7J9BklWyVzcl2bzm6EFzhP3L1VnxkAOHMHTcCE1i0Qfs
	vt92zsEwkShOpOmKlUviFsNxTVf32owx/YdLLv0puFpxRBV5mQlxYnlniDYoCmCX58UARYEF0B1
	dvEvbhN5uCNQY06uyEmWc+q9E5c5ZHYH0AvbU9tLYi2dLfbP74wUeuUUbG+G6km43y9XFCoN7QO
	dwBgJWagllH14koxz2IjQJ/69ZyGw704RQDB88knqKi+TLKf/ksQECCB0RulCjMELCbbMoK+DCa
	/Z2ApSlT03jqK0y9J+ztZf0xNcKpClpf3Eu+xiRxTV7Vrxzm1LTrilVnBMJIYOP9hIKDrVHrqBt
	+K4c9cMXsSfsCl7LMvLnQrWWAZvYmlU8LjyWrGYHrLSYmA+hHIWuAyCHDvbgikQW09iK+1yNk5a
	mKsc1kunawHobXlQQaO40c6glSa+j8XG+feRKR+NQL9a/R9DR3NsIJrPdlMPzvNWOoYa9ApJaFH
	7Zxjymz/Hj5DJTD6W7T9dDiLNR5c39Pc6/5Rb9CeXsX2YFZYoEKBLfX3CImVXyP0wDamKANDplB
	0pSPNs9I8O7PosmaMFrSJQzmFpiWyvX+FNOYVauQoD70hRm2pr1KIYF8hDMEd9KgSciMbI2F22w
	DI3Cq36m3zmw+hCkSP6PSOFHgDtPnLEqPqN5dvFSJcu1DvM1Je7JJfYXv3vxFsA==
X-Received: by 2002:a05:6a20:c915:b0:3e0:c955:cd5a with SMTP id adf61e73a8af0-4234241134cmr6598342637.68.1797272900495;
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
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
Subject: Re: [PATCH v4 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157047.117.7813381870772802393.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-2-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:45 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
