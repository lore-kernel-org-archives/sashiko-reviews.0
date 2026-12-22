Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920244;
	b=Qbz623ZO/Xk4EMt1ZExT3BbxCb2x9cIK39KVRLWtlmkRjFAKADSSB4n3xttuYCLrTfYU
	 X2hOPzr9CIKWpIY60fqa5VCJNkvWbjJNSaKPWOl2Fo6QwIIorKi5h/55Z8uct9NAzLqNO
	 gXAadPAEyrWFYPYD+kZ9DtOQm8DZEIqi/rFfLxSaSPQ1EGwhI7Nsyj+Yv/tpCeirfSBJL
	 qHLGKVUtB9EB+4k1u1tiopWaIi2/YRTj3YyVbwwsj7qy2Myz9MZBvE57uHz1YoH2H7j3Q
	 nBsefBRH43kePl5LrSCApr5QX5KW4JdO60xZe44tV/20kaj1gWrLCL5CR2bWMpu1yAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
	b=GKl8/hOcmuRFAApCo3olHQIYZTLXbHt5eROO2JPOrq7qdlLi88Lf1P8Ehgq+EDurBUQ/
	 4N8TXs4nsnTz6kXASqZe6b1+d+seQzO9ZLA5OxDpBswvDIRkaAgPf4bEsgTcG6jX6Lv3h
	 L76JEHEBBs1tkLpKiGFh+kFh/Fugh2jg1kCL7uac592e8CMUmhfTSIyd+D4V47F8aJTeu
	 i2bBmk5p+nJ9QyOzspzJYB0qsYqliXA3vVAt+SCuXpwkoRHbEBz0ZFzcLI4YBBPnYfhwn
	 2FvwrJiHKJtMkyOjhXmyER+XeN/zw8bk8iG8t75d4poOksgb6nkcdyhwrtSI+GrTEpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GW+OIRX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DBE606A334
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 06:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DBE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GW+OIRX+
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8666b65d9a3so210365a34.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 22:17:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797920243; cv=none;
        d=google.com; s=arc-20260327;
        b=eIIUlEuriaLlsnqDD8VxilEnSgz5fa5rDvPcIzA3MK+G3+sFW8NLZOm45aODAJa0b/
         ZkRbPPLnYK6LS5dxLTVMvtLMVPKk80tqUt2DhnVDliMtrMuJAFoeii6S+6TB+BGtaOTX
         xXyQUOfMlxxWvjz5zk5H2p3/NHi1iu86/eC7bn2wTouBNaSG616Mn29XPkm0GJrD/HOZ
         QzYNBo/JTYID8j3vgr8IQX4XWJiRTitL5xkakuVzRCFdO7A1/I/7LfDRpgPnvAx0dyaM
         YHIe6FPg2PjoPhq9kLOMQ/a5PVRlJghhx82d6juPmUUfqtBttcLfB7I2xWDxjo11pLU5
         JQYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        fh=e1Dil6ymgSP4D6DTA7mRDk3yNb60OFSV7lNHCr9jreE=;
        b=eXmyyJbaOrXOT/hbN+jhBXvo6hab0NuJ5IaxuhC5+MKiamfj+5IGGJOXlpc+I53GGu
         EOreQ6YQwuVK5OBb6FcrJfrSP6yznv9+c0hjnItP/uTeLBAwQ48m5GEfKCu6hUEXMLmI
         a+0UKb7eOOLac3ufMxsZyl/RVTdE9Gr0L3lJ9am20oumKOJr+khI06DUEV4rmgHrXwHD
         W1cnkG7EOLct9D0QDX4EPpgpYkl3x+vdvO8RoAI6eDEBHra2idautt5dJbFsQZpiL3ZC
         P11WZQWAPyhikLHln7Tp3QiaBk+/ywXiJbRNDE56jSZWgied+g9dvWRzaPSKbyzdtQgy
         tj0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920243; x=1798525043; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=GW+OIRX+qQQkbtIYSg7vO+694w29PSzA0D2vhRYJm/batar+HjFc8FiISrmgzc0bH3
         1rkl+/s2VeQLmKSRPqgUyNiecL5Kg8AwyQCziuDc2go/sbeEReFJKvp9MHzWcwTfu4nl
         yGlYaU1UWv6G7YhZUA0ATyVLDmTL3TDvNM3DHUp7BafsfHiSMyL8AlJn4y+SHaYmNzIk
         Boqe5mrjAaz/EAZ3n2iezW5hvPw5x8jNzwju01VtGTCu1+ZdxZ0lzdCyHnTlEs2GJudE
         lkHBMucKOUC4NTiJRMkgIDNIFbnqggB56kEXDNS+Mddi5ro64kDI91AUugRa2W88tI/Y
         U7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920243; x=1798525043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZtMc0g4HORNRdlrKJcjGIIhj18wSbzP78hBqwJBVHw=;
        b=1qGDbrh5YPstaBV55yf1BvLDNp15LiDTu4ftzXNUXUcM03+R21miY5yLtsbRhJc5y7
         5k68crWDln63YPDg/yDH4ctF6xVq4bsdLPZ5KxH1G6vbMfbe0eKGkRImfrz2ix9bfDER
         YMNXXBTZtEKj5HwwWhdX3rfyGwanv3wIIk4NlFYPj6aiM6LWVY11UykaIIFMw8uHHYLB
         1bvr8YaBgFb2pl/9Zn0ZqX1MG4LZM4W8V6SPWwrk1iLy4OL0KFje0KZ4JoidyLH66eCy
         lEmISf/ukzsAx0OQeRiuDwUs8FYVmglQ945lBZNGRynWjxHPB5ewvhI/Ef2xK3eO9W1c
         zkNA==
X-Forwarded-Encrypted: i=1; AL+hErF57MckQ75vAvNwoIzc5WqS07TplnhhQc+sbQwT3P+DZ6IPkA0mbLmXtdayL71xJ+jV6SQi/yymswkbsz4LHDg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH8bnQfP8gmcyrzDq1+OIqTv7qWe0NOGtoslHAxFLi9/PjYHEhz
	5RTB0tcqBYPOZNYRooiijSVDY6Taeykdv6UZqWJOB0fwsu6b3a9x3Nn5YOZL5HzPVX30XBXBkSP
	ii63wkoIxUPXG2IOAbMN8YxZHPtdS67g=
X-Gm-Gg: AZFdTZczbg2VY5xqdtU/C+H31lMFc6gSTYDEeWR7+CJMwxoOUkthHTZhS1OX3Qwr/U2
	6LDV4BJM90KmA1w6JfWvyOQVhGRo4fbU9DqbsO8kHpBzvqB4tKworE8f0b2Hl/eZuY+sBK9i6ei
	Q0Xq9KaN53W+1Q+nHhCzq99NKwicT8vcaIe+UFjICLsdI6Jyb/yxQZVDnwkCogbsW+bvbmMNqnY
	CXmwkhNqZEJ03f8bEZV5gzY6qKsDmQpIdTFqFQs3EV6SYCKB6gVP1y4Y4raTC/X5TCQHuwI7s81
	G5UNIdAR59ybY+9Z+0E28DhkijFQVMErpOc8ujBg1Ww4a19IwB/hOlNDI8Z2IRBOSRB3WOxf/r5
	fZZlVk7LFTfbfkvbJfGJuGOdYsApZyk6GJ1D0fdWZKJM20mYtCOD1sxdxvgmPoqA2GUmBlOnfFM
	PsqDhTLIPu2uKFAs6BYasJJ2amCrreHlZj+YWLuJuPhRa9oK5H
X-Received: by 2002:a05:6808:1b0a:b0:57e:e1fd:f9e0 with SMTP id
 5614622812f47-5899e4ba965mr970131b6e.41.1797920242984; Mon, 21 Dec 2026
 22:17:22 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com> <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
In-Reply-To: <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 22 Dec 2026 17:17:12 +1100
X-Gm-Features: Aa3M54okEFy8rCwko3f_TTBfpyQT5FjIiuqc2uuLuFSpMM8w3cX_FPrNDXZaT3k
Message-ID: <CANOyQmF1SE5-JCf+D83=dp+8xhsaG6VVSQ_=o6_Q6jpX3xJUUA@mail.gmail.com>
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, damon@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Kairui Song <kasong@tencent.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng <qi.zheng@linux.dev>, 
	Ridong Chen <ridong.chen@linux.dev>, Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
	Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 5:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:

> Is this urgent? If not, it shall be ignored [1].
 Feel free to do that. Happy holiday :)
