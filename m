Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827803;
	b=HXPagpJP1JFwpZ/h4Li8eRD7OH9IdC7LyasowRtZADbWraDeDOQeb/7Gfm9GfhpXpFWL
	 +mtKZvI64wE4dyOhkI2d2xilL+py664EFIPVeD6yy8/b1d4/Ol4n0Bsku9T5Q0IqNahUa
	 /UX8H4X7ddqZhRDrgcDHFSvFItGJ3QS+yWOzW523rGn7Qg25gCHPryYQ00qTA/+U9Hrh1
	 IKDei4tTTVw6o9Omqr5WSXXppY3ynqaWRnJ2S+7oEi+TVJelrXBE5daJgHwJSNC+1b3Bc
	 dYaDQMzZDfXVRPqqIG+c58wITs4J7pEfdWPxKTgor2HyvGuS7HfZACLF6DEcqF7lwfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
	b=XwprMHsK8JW/MrCvCjf+x4B9Jy28Reh74OmKeG8CzYTKRlTwxajRdMa2zwy5CjPLr8UF
	 7Zi1xAAnyS2ec3ynlrfc/d3rcN2A7hm2ajYF0NMHPqqp7CaqvTO+1DnfpIy1tUkt1bKGm
	 Al+VBdXt5hYszTprn9igmoWl1hGuV+TJzBRK53jDXd3v26HBB5Lvu/DkjSLeMHSjd7/Oc
	 tviz14KdN2iUzCDSeDIgKBzvpFI21mmlXcRzBdZeN2bt7jtrVjn5wm8WWjJ5e+RBnzEAX
	 IIDZcYVmrmPzIyEu6F9RKIcqJLRwvH0wUW+pm7LtEJs3G9jPBXZPPvfiMOEgGoApRFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GI5sm33/";
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C266606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C266606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GI5sm33/
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so3641825ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 06:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827802; x=1797432602; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
        b=GI5sm33/e5WXG8ZV/0fQedhDaoRw3GEK5Mj5+VGEWtYMUzM21sxH/Io9oi+WIodOfc
         T7YlsOih0AI/p/Deyry+/ofrv6MzZmKjDrEqZqgVL4wmSa7cj/c1UcGZCoKgXWstGGEa
         XVBlIv3RjQDq2s65wGHXBLi6msdFG4B75jfMkTwY6xPpqC0OmeokE7KLF3SQDrQedlrG
         jUq8/gwgqIVPATXIXIIyrPIugEpZ63TezxikXk3Y+r0c3QdCJqkULaTWZLUPe/WfZt+W
         Ld051xvKxnbnFBQK9FYu7BzOpttlbEl0YDdseVx8Y2FvOJNsnM2X/mDiZg5pa/iq1R7q
         jJGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827802; x=1797432602;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
        b=c7/FG1+wOyNz0s6XMRXZQjOrAyH3mB3PG+Ip0vl6KqBkyP0DDT/sWzqx9bpYzgnH2R
         gABD4GRwra3PRqNGgF15mCwJNp+nO6ocR8TmuboHI6cWJc4LJn38hc/acCTGPLHOq+Lq
         qM2HUX/hVa31/Gq/sxClhORl0WChotcS5ElK/GVd+EzToNzw1NoS26ISkGLizZFAB3pB
         v8FOxUzWLyUoKH/U63i9ER7pSEbx3pHRkNzJEH/O+DPOgfglaarGQ+7QePV2qekwRMQf
         J0pcyhQP5mC3OXi+KhIcpYGaS2TZuPTuuk0N6JdRZGL/65g4PQzn5o3Nv/4encBV7Prs
         oo7Q==
X-Forwarded-Encrypted: i=1; AL+hErEVNFbl5Qz0U0nSUkjLAOtuF4xvRiz++4GdBsEL0KTjAOLzawmFXJxKuYOzQzA5luSaApVhsHbRgmqI4Tqk0UY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHkv7YvseJIzb0i9frp+L0vG9hIcGT/Wx1OFTPSxZCvTT+wEgux
	sCssRLgD19FIpMsYbLNXvPxlTBSo/VDvzyDr/888Dla+vc19hRSybosJ
X-Gm-Gg: AZFdTZfC1w13zKsMk57YUzSLztdBsWxtPQFHjr+3r8ir2haBbfkdYfZ6UimQuUWFzW2
	byCfPJLKJS7MnqbSMBChzY1vQCirfeXAh0ohySW5/tUXfWIqe54wwft8XtCdE/nEv6eC8rKcDFz
	OgdgmczUpkE29Kpc2MCQefUVWoe5OiUuzuvnXYGHbNJYBVHaOABq1/Wr2YPVMdyKkJYHlut+Gpe
	u34BYN4iute5Aau1M8WZFdCjXQ9SVW+niUIuXs2b7WyNewMzfYPZCo8kfjjzk1fgn8ZMQoAXPJ2
	nPm9QONWbJin2gThzB0t2KNFQzoOIEj22+Tare8TQqgWqQG8LPGmRljrYxjgyfgCgMpHz/s69K2
	kxJ7odG05rM/qYaUXpEOX5/pwtjegkOHgRQ22M1H9CYH4hB68bCtJYTUv1KT93GAKR31oSuEVLF
	8xSbjSdW+uvavYrx7I9NUSWQW4m2nOq2ZQH1G9cOpI2ur9ekp/U9RrMI7L4jHg2pCLrQ5OdMvYX
	sL/6m4Oug/aAQxGW90DFv3xy8kkseH0TX88henCT70CbsJnAUALlGyNd00qzO41yIs4vYkhXZnt
	Xn/llEsaOR4vj4phaZyJyTqP2xBM10uWZd1z3xN2bHfCkbD9ArzTbSlt3NWa3fh2RzzBQA1d3zW
	GF2/XyBu4ZazeQMY82WTakbYaDkgi5OOQX5QzYmVJ5loNS9cANLpTksQBCeTu0musmN2QVokpUU
	RroFSl87Y=
X-Received: by 2002:a17:90b:3808:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b86f33bba7mr3512209a91.45.1796827801910;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873219314sm1597796a91.4.2026.12.09.06.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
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
Subject: Re: [PATCH] mm/damon/core: fix typo and grammar in
 damos_apply_target() comment
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 01:47:02 +1100
Message-Id: <179682762257.6.12269138391181393074.b4-reply@b4>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 SJ Park <sj@kernel.org>
In-Reply-To: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
References: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
X-Mailer: b4 0.16.0

Hi Guilherme,

On Wed, 09 Dec 2026 14:37:44 +0000 Guilherme Pinto Barros wrote:

> The comment in damos_apply_target() that follows the
> damon_do_apply_schemes() call misspells the function name as
> "damon_do_apply_scheems()". Fix the spelling.
>
> The same comment also reads "and not violating", which does not match
> the preceding "doesn't lose". Reword it to "and doesn't violate".

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
