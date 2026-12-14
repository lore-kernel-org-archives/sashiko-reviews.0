Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215075;
	b=oA3nVll7rg8Bbw8F6YgIbwBFZ6eCajv5TI2ZXCBDEOAe8YpCZ9AppMvTT2qQRe0Fc3zj
	 aAkrZ/Xsi4sK5yUDPVeqqLBt4PGmyP0AqYPqPIDYo6cZMHX9jevKVJzV/5YjeF6R0jyzg
	 uYl67Dsw6CKF8hRibapQ4bXAnh0TwbO9Hl6hXiHHhDycW46R+IDktwbyVeJuTxKV7eTIL
	 X5/FueGBKkRINeJN3ODhPc1Zu7aKj1VsGFeKna5XBi+Xg9s5LbxO6zcrdmsI6r+9m3y5r
	 P0GjOkEWVoSTUsQhJmxVhY36GN6/e7RxI3A3umod3L/pFdXYXuaskOs9OxJfNXZyu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
	b=4vDAEz+ti5rnLFoXDD4pLtkQb3PKR7w96u6WO1CDxuzkK28n48QmCRMUrp8369/Z/3oW
	 dNLtv1k44W/Rndjzen65+b2LFxCj0OwU1EhODLWmTF45wDvd06Tw7evs2rKxDulihsuaN
	 Jyen6oZK2VH/ipHxkzGP5AkojkZcMLb1KXVpQH03NcqPoKqWi+pO2/PldQgITghmx5tKL
	 susdSiUf3FyzB4kDUijAfKFbv+Ohvgn6Hom5b/CPq8yEuWUoRTvh2+0oiJ+r39w5figG5
	 /txZpLdW9MC5B6hqtooUE+cLzU4fSnPOacnK2Du9Ye4qY87CIa+a54LnxEDPR8ex/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1hKSAYq;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EF5606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 02:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EF5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1hKSAYq
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso147001a12.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 18:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215074; x=1797819874; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=z1hKSAYqyqtd422y4bQi0b36SfvAW8Ji2V/1uhUMtQDnggYkYj6YrzHb4TVQD8yldN
         rI3/QqC3HPYQw93n9Efz35xC4sQw3xNVcZIN6o/kEjO3j7ql7PYxhegTZwvvY6UzkxKQ
         eseICoGGfnVDBNP46w5ZDsqvPS5N5NIqHBoBcyEP1yqT+7fLSvBwtEzUvwFwlXq3lyUm
         dzHW7C1VQa5izbO7zxDl9+HrUHlxwXt/ebda9zqNaRB2/RKDgwhMI39mEAz40oqhzZ9R
         JjH6zJfILef3c2+BZTgtj9jeJO6zehwRRTHoUuyHZM8QFoA2164RabMzVuq+oUWTPvBK
         XZRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215074; x=1797819874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=VeS/mR2Cnc1A11u/YwNwEp20g5xPzmHaZfsnchnH1N7ayAsuCtT9iBssqwrEoeNlGB
         g3PVjpUw3WUVRvA00YJTKtE5wpZrSxaC+vs1lfGuasR1u+0/o83Ak0OBaZ9Vf53EspgU
         6frKJCvp+v3lKpBJboDQJSyMP3vFN+TMd8kwcWxQRsGsXBHsMVk8ZQPb4sVbxzHjPTkS
         83IUisSKu8CxPv7XeqE7ejTHNy/WY8Ztb12gkDelRTtnzi0BaNLP706jS8Tk2pSedDwE
         P5tnK9JTkRI8UWXXWjRbXwJ0zq0R0Zlc6EtPH0GxfOdOQNls4Gzp71LMVjgSUkb6jChL
         Tq5A==
X-Forwarded-Encrypted: i=1; AL+hErFwxkv0S/osbEN09TqYqTTflmgqqfZO4dqYJ+ZXyVJUQ/sZ0LH3fFH4yEQtQsWf/+c3FooKnEDQU8Fz6a3tM9A=@lists.linux.dev
X-Gm-Message-State: APuU4Z9V7+1cwVQRLNYNBv+LDMYdY2Gp67mV6xEoHrAwFMuAwNfQDXoH
	b9gKbnExXbGymPs2aGkwemY+zYgrp7no4Jfo54IJ6LTdRN/4QTjAwi3t
X-Gm-Gg: AZFdTZe+ocrgC0pffjWskK3zoW9VNBBu8MxN2/eXD7DqfDTEdhMwvA0LWz+nUMzls6v
	xIfap2mt9GtYzLbIgrhj0TxcThZmRDw0ovWSHB8UPaswqipwybgoxAmq7t3MZz/6GW2+2f/boFE
	co0lwFmdzEJo8Ry5bNpAdrc65lK1TDCQ9kUPkl+GR162WmB9cB5NManfrU/BcZzDdKIqMD9yKH3
	0BWoatHdMvuFtS4VgKfZiZEM21RZaporVpK83qrSS5MNNBfRg1CcJ+pAShM+18AAKpad0IvX0qf
	RT7KD7oYO5UyNA8ePzrMSInJPj8Ny52kvgq7JoASdQToWGJXyiy2xZgA4oXXmp+sfNiHGfOLsyU
	q7zRo3dhcYXm1thiyjTqtBnzfoSW+LCmBrlabaHZgfZU3gPDTjQKcRZA7jvQa3yT2kuv7y8CESo
	ufsHAE/hmw1Qtd/SK/M7uW8lDZI34fTbhQVpMY72BOJt/6xLyjXQBKZgCKQWfsi/qHPDt//6q1t
	iOIUYhObqWlCmaInsvh6B8xU0dQ/mYP7GNrB08wLDdtJPT7v1c1WWwsBal2VyyH0eMJJk+esabo
	wxbrFvELrbF/zMHeID+Ewwb6KMkm/xumM973USkH5Es8dlyy39Xvo8Tm8CtpT8e0t9ql7hX5dIF
	TEIksIQ==
X-Received: by 2002:a05:6a20:2d06:b0:3e2:d2d5:68c5 with SMTP id adf61e73a8af0-422b7411ee0mr3399338637.49.1797215074021;
        Sun, 13 Dec 2026 18:24:34 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1e0a5bedesm480234a12.14.2026.12.13.18.24.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 18:24:33 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Barry Song <baohua@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Brian Geffon <bgeffon@google.com>,
	damon@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Kairui Song <kasong@tencent.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Qi Zheng <qi.zheng@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Kairui Song <ryncsn@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	SJ Park <sj@kernel.org>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
Date: Mon, 14 Dec 2026 10:24:20 +0800
Message-ID: <20261214022419.38109-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179718255268.388778.6537896078957883212.b4-reply@b4>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org> <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com> <20261212092649.40485-2-lianux.mm@gmail.com> <179718255268.388778.6537896078957883212.b4-reply@b4>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Aveline,

On Mon, 14 Dec 2026 04:22:32 +1100, Aveline Noir wrote:
> If that sounds right, I'd do it as a v2 of my patch with your
> Suggested-by. Or we could make it a two-patch series if you'd rather
> send the walker part yourself.

Either way works for me. Feel free to include the walker changes in
your v2, or I can send that part separately if you prefer.

I also have plenty of resources for testing. If there's anything
you'd like me to run, just let me know anytime.

Thanks,
Lian
