Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319643;
	b=lr4RIFZAu6cMH55RFVf2xyzIcEjbfk1FMSDRNVmOdiF8c5MwcI633k/d1nydqvl1ZQcE
	 l1V8nBkTID7oxZFqeBsviG21RQ1mvbe+O+GlhljeETvcnnvKquOWJSFmixr/OUtxDweuK
	 2lRsndK8/A73Olk3TJGNqyyyHdLn8lKDgxFP8KlT8pOqJxJi5Y0bY5p2ArOSiXhVMrbel
	 gQIPSfwTacMeH+9W4hmImaSwgA+sCC6PWbqrOQZ8wAegoKRnMthtIrEP6uFsJwdQOCP9q
	 sQiEisk6IDE1pIU3RNvmle1/rr4pGpBT9HC47/BoYlQ30NFElst0rWjC4MpigTK8P7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
	b=kzjGMxTqoVe+I//xsuxxFtUWGvibyjvzDrOSi3/PljtsrLD1a7uXKbR6PARIPMl2cusl
	 xyRXjnexrilK5rSaUuMtvmYtbk6X1r7HynBkyAmRUUA/pGZgiK/54sm1Uu74oWKPh/zvh
	 e6f2tJvy1RphUgviUGemL+PfaoD5/+QaVr4V8ZrqvsCMMucguyvMX87M6dhovleZPMPwm
	 k2/QZTD01RELw1J0OpR59YQfX2o2ycvT7G9wFLg2Sg95udH1p6RlYpYtkrdOb4raJB/mq
	 NVFfbRkich+fkQhEl8THheQbFByrV8XDKaA6If2K8jd4MbUCZmY2lbYdDmGrfl7inbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEMPzDoM;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A65606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 17:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEMPzDoM
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso1303135ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319643; x=1796924443; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
        b=oEMPzDoMQ6wZiHC/usFdQdFi7KtAbJPevQvfkZGD6yppRQSQ5cv4p9PXTrlY1uo/Bn
         BGdubSBMXj5GAkWIIVOwn5WZ/JgG8AvbQNBk/2pAURuOZ0QLbJycDEdO3lmfO7x8YmEz
         jXUNcvplCtGt2QS3Ca9f2xKqJs7VUJ0vwVGWPYIYO90w/SnYMiI0A8tcqpMeyo4Ul1MK
         ynfwbFPTXhyO98rikzrtKsqsPWc/F0n7RrJ94Mk0evLQHvtEGNTDIWcEX+A4nPGbzMZd
         yH2ZFeH5zL08aueH1El8bCCKqocOL/grfJ3RlNdyS6lN2h8FVTEEZ6dcczRgm8oj1Tdm
         hj/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319643; x=1796924443;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
        b=jCLfGLUNvDo0ZN326azvVsJR1lV/WGdks53WEWaJm7ssqDpnoQMT5PLdmZlLGzzB8l
         3lbfFOXXLSFJVy1flhuODGfSgbDnYZfjyLYRDM8KCXFre9YNa+BgR9hfPB1vYL2EF1QH
         +8bLkHiA7alm3UciG/paa/T56uUsCAeFvn+6tpY7Xe9jEcj/btlkOE53piNPd6U/0sjM
         v6IoySgblRScXZvo+rChsbN5W0RrTcOmFKbDYA7kLdeDm1jfOxYnLFi6d1lX714e4to+
         7PRliOO6k1gwmVzjNSFq4ip8JfhGPOORTKryttPknYkXDHEffT1n2QJWeW+14l/6lKLn
         fGMA==
X-Forwarded-Encrypted: i=1; AL+hErFlO/k58P6d/IFowL7pUGbBWs9izfT4g1GRCMLYJqRqgbgtyK7eR5vSdakeiWLOpuiuV1Ea8xl+CR9Nah/202M=@lists.linux.dev
X-Gm-Message-State: APuU4Z+pNqd9wYDF68sOS0Oksa3TaK5qzdhGIXfPU+Ia5yDq6egC+HQg
	Y2YI8kkqUZLVLekhf399SJEyNP0jP7ajo0k1Lrw6JJYGwgzJ0elTzrlX
X-Gm-Gg: AZFdTZc4jTuh1j7muuyWDZDWj0S1JZSM/O4/NTO2oip+3Ww+jdHCSh5+gAqR8V/rnAM
	dCei6XEvbxR4mAd0LEUMKLQjcsp8bzT4OZK4RW+l2q0HXh1nG1ta1ukJ4q1wqujULEHcE+um0tT
	G7cvDLgOWc8ZeELTJAd8nacXgB+c/4wEs/RJ9blYHvKfU4Wsb0fbBioQjGp6cuhd4ozQGMevVem
	5elCVtwtbeAMt2c80T1hZE9AJebmS/Qz2zQQKeTC/1vGTtB0CrGWUCklMfIyvZXbvgoKGXdBYhx
	eNJzTtD7jtvWxeL3BQppSfmmvy1J8XY9VK2AIGh/YGLo95kzS0jgb0UU8HRfyxQrZtDKryGmwYD
	zyY9KDbhAn6NSfCxoefDjOBVo0gQP+/yY0B2Gk28m/A9OGPGH4KjkmomfMAj2rtiwhfFjBbDVzU
	H5KmRuL+E0dB1LBolm0kbgnV8y0YGxmjcBJFNTsQh1B22go0UqQ9uoJPiqU99Y/IyqAudBRc+49
	g85jRqyV6qKA5BNyP4bZ4LFc+q9GEmnmSqGKE2t1LGgZxAq6b1f9rrXA7JyZlJWgHGG3JWahZqh
	4SOiOEM8vV+d4wg41nyMs9t/VQw+OO+D7LiFvC5ETkTNnfGuTP/I/PKi4ZCp9lTFsvNGUipBsI0
	02SjqkS1KpF0H0tZsU02rgKfPIh11cqrvOjyBDj+8yTSxWYq/88wwUo97rsCzyE8=
X-Received: by 2002:a05:6a20:244d:b0:40c:7504:b73 with SMTP id adf61e73a8af0-40c7504a1a7mr25478180637.66.1796319642631;
        Thu, 03 Dec 2026 09:40:42 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e456a7sm24258420b3a.29.2026.12.03.09.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:40:42 -0800 (PST)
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
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 04:38:23 +1100
Message-Id: <179631950347.120748.13154279814127682244.b4-reply@b4>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 SJ Park <sj@kernel.org>, Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <179614474316.1073623.13833808548597202010@skku.edu>
References: <179614474316.1073623.13833808548597202010@skku.edu>
X-Mailer: b4 0.16.0

Hi Kyuwon,

On Fri, 04 Dec 2026 01:43:55 +0900 Kyuwon Cho wrote:

> A region whose converted end is near the maximum physical address can
> make that addition wrap to zero.

This looks hard to trigger, but the consequences could be pretty serious.
The code change itself looks good to me, and overall I think this fix is
worth having. SJ, what do you think?

Thanks,
Aveline Noir
