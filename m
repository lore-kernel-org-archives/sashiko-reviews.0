Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272813;
	b=Vb3UhFPGY4B7Sq65Q01MPROzzGMUTZcEVfnePOuI1YDneUrmAecgus/FvG1vIBWLhWV/
	 qIGZgYvOKKT4Eulgpm+KdBUqbOBuTT7/mqFfCCzcBdGP1WicNM2Cw5xTrL7W1HKIYBuTj
	 Xzh2IYda4nypKdwPK6RArUX0PfXgdTLeGlhd306yrtTjJBkLSc7e77Uf/PB3p6W54z5mY
	 AwedntklXTpl/V2UKVt19Qh8C19M2IoN804X1UV9CBeqlGsz8BrF55xspPso/HIZxIgf/
	 FXB9kBdGyJJGOI8ezMPOlsQ9f25XmxN3M61Qom7TKy57GQD8uBJpHO+VXzJNqLiXEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
	b=0zhGYGlODaTeudrfMLoUWGmTaPwvIJ5iLeYm8it84setHYtZWAqxio2t1bodrGWgLq+T
	 Y8L9gQ6JqA5qs81NaQt5610jYnya4r8kyi6iXviJLb4TFZ8uTzcgkogQ0UFUPzRdbRKkR
	 2WEovEjiGVzSI/RtZ9e+7ylr4uI5N6QaZYldxC2AjETyxeT8fKfZ7lhSLEnSqCE6dX8YB
	 XBrUfYqWG/x4r7klw1zcCVVr9A3N8olY1X2cI2o3HXsqcgxpSowvQ62dsklhxLNXnzgN8
	 NnFGxDXmpQa4WpwT6o/VG0y1EhVg/AglCF1+gKXC1OLv0sT16dsGgpTc2ptGiG4jhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tbqmFsd;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C755606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C755606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tbqmFsd
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so28937565ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272812; x=1797877612; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=0tbqmFsd2JPqjI32kL42g6Ljm6Cc1IpGGmcUDFZYnL/IZ0TXOtmacduRZ0SDiL5Lm8
         ZUuEVLiBsO4QZ2OyAu/89Ni4eQAO/DCk/Yn5F8umrCyijbkUUilnPkPsdigPvMkC6Itk
         XeKpK21uR96PkdnmFR9RFR4qasc8e6KrV2gzvGvEmvnFEqGf70NAxXT00jgonaPXH1yk
         DXgNBt20Rty/rbqiVqSDSSs+GNSQ18bADa99MsMx6hHvJfGeB9PE9h5ICmu9iOhlkb14
         kfeq89P3oUhijiWP2+bmXF1GIoRaEXV9eHhOQCP17TuSRi6KMAMZhrlWXQHoJW1ZvNRM
         4yBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272812; x=1797877612;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=m5Cw9iQZRMJ1mP5dqMsQHBtZoQepNUIr5PBIV+i3Z78AnRIGXd5fWOSo8bvDIIcp1Y
         ImX4DRv+THkyYAbim9kaVe/YfJNGArFOVFY4F3HyQu+ApnPewSMP8m70G3AWSo5Grfio
         CStmSu6jUJfmKCkZKRc5UT/QFXf7bJq6s2D1vCAXRG0PytauCD8qmdfT0C5Hcg4tQfCR
         KaRLHu3fSHDRqZmP0NqVTYv78JdVAP/3dEEZD97vzQl0VUVHfliEATsmNkLXn91Nk4/E
         W0y6kuKYy/ULj8UxC1qC/kvLQsiUqLHZs3GNXCZDSxICv0W0jgVLEFZCqb7nQRbUCJKs
         mv9Q==
X-Forwarded-Encrypted: i=1; AL+hErGEdg6Gf1QGZ17Gd5a9GPeB+oWTjHtZdGiYFqBC/Ulhog09h4HGGerD/KXLRrnsOwCTvL4mg6moJoQ2FXX8V+g=@lists.linux.dev
X-Gm-Message-State: APuU4Z/ioqLn2wvYiBjpd0kNIw4X5zVwGMvaTOWyNCC344ct37f/D60+
	IbHc0xwD5QVGkBgQsVP23lTALUn/WUnUG7ls4sU4vCMVgb+GwvY3uUMf
X-Gm-Gg: AZFdTZdND4cqRNl+NS+TIdH4VMIO2UhycoHQrv8V+HfI5qjoT5g5k3kitNIbogyHYTA
	/EV9jH9fBEe1NNUm5ObR0wJGqE+yXQBO1FvuhLg8rjazwBwkaZFvNKnGqlySMdGkC6KIlvNwS/6
	y5pGKQP+xTebD/fNU6jpviPxkKvLWfHv1WLe36EMHHD8soBK6Uen19s8tOdSXduxHoccFFWKSvx
	grsQnGw6JTzZk+bG7yYrYioGhT/bGcKKYWwR0zal4Y8GwzEu/FQYgS3jZlC3ioaTl7N6eLNP4dt
	1PBvMt747n1vIwV61W+pPhsxDdLMHEtWBd/1ROOA2xubf+uZo/DRlpXUpW5xqtOl1MfXKpzDEIq
	FesOe1csXcV3aOjr5dMoHD6WoaedhuvRLElDSlwNY2vICIswKtTmBiDmTzM0rdwNumSGNUe/jAO
	kCvcas0utsZq763q48XlpOVOQOb7BrGgm93g7y3g1bdCFM0bKauUMoi5PsketOnNhGpCn9V76ae
	5qgIIKScQaCgSyZEZzDZiOL8ECJkQVh4UGHy8Bk6nSzXECxXvP81+DGBN/gsqT9IjbcPXUQvNAo
	uY8gHERUxBNRndvzdr5FRlUOnuEvdiARZBPjmmVCRrs9JfAX+s6kgqze/VbfTTJWRcxaUZkDjXl
	I2tC2j/a19zkQ8T3k3ahaf8kPjuHfLFMliPnYyxg2B+VGf+lHK7kDT2sd8Yt9kpg=
X-Received: by 2002:a05:6a21:2c04:b0:41e:f90a:16d6 with SMTP id adf61e73a8af0-42341d1b25fmr6551248637.55.1797272811496;
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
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
Subject: Re: [PATCH v2 2/2] selftests/damon: support 32-bit systems for
 access pattern age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156873.93.13303082590960872007.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-3-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Mon, 14 Dec 2026 16:15:31 +0800 Enze Li wrote:

> Use _damon_sysfs.ulong_max for the age maximum, as done for the size
> maximum.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
