Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795492;
	b=4NoUkoGnjfK9C3lz5kQssFjg+IhGReNnR3KKx/yMyF9xn4Itt9+BQFRV2169tIUNdlHF
	 vxFZHprdOabEuhldF6Hq0WAN/zC6Y5Vo6VS9cbaIj+KmIyRVgGTcN0LCzz1KG/q1QyVmx
	 cMIbm6lEA2YOvd3Ul7BQpBqFhHdXDjrHmH9CD61irO6m9tPvzK+p3YZaGi+rjoUxNS5S/
	 wB1k24Tze3MR+5wDgUCIGd3bAYx7qMbfQ1MKxt7fet+pXLLRQsAM5d/AFIWMCJ+letl09
	 +EEk/U7ixf++6faPT4WfayzUPOQoYa7JRm+b6RXe+SzMD4O1r5fBHFE7LWJ5DyUDsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RM0fddblDHnveNpmuLxpIYTinec34BPftx/7RtslxhU=;
	b=vXEpwCh7K64E/293fefpTIaqZw0zGYuv3aoCUXY2bYBxf/SpK8xGeXuMAAV4kS8nT4+E
	 MdahKg4Y2oyHkTXMkslPiiH5Vnbkw/YNenubsymSXJg1RIUwpVn71Tmf+CKIuSTeuE1ZP
	 Zwnv4RPa6tma5js1UNbl9JFgrRBafsh6bZvLAVV0MI35uVWnMa/J66++hB0GTLAhgKZg8
	 9VOJBTtb8Lt0DhlTNOyqpmvWqs+Y0LkRySsmthw+NHyNpXHH3n3s4E9Ia+4XxTGabFeB8
	 cfqPB462f9faQsQjXVNVgjucTzuP0Is33y7TmRJM9aCh7/hXZa/vPOw5EOhI6W7WyVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=esAo9BFk;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BB9606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 05:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=esAo9BFk
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso290955a91.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 21:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796795491; x=1797400291; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RM0fddblDHnveNpmuLxpIYTinec34BPftx/7RtslxhU=;
        b=esAo9BFkIlz8SBxLi2BHzAdNQYFMHz43W61W0ZMHL3bt867UMs6/MBCYxaJy18qx9d
         spy7qXzHZZFQG0xmXz/zoj63EXoItaWb2T0JS0S1ZaCbzTkU4QxqPmNNgaAX9vHONsKp
         Gc27GeEkP7X8xIZPRLeJXqXw3b25njnZGw08s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795491; x=1797400291;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RM0fddblDHnveNpmuLxpIYTinec34BPftx/7RtslxhU=;
        b=0yVbld1qlm0n8UfT4PX7/mVm3y/vjxQHSyp5aYM9/c027K37YFuS77iBieIIqSJjMg
         3dcF3ftuG8GTLcaF6QKo8ojnJW73pGLbKl8HI/Q2aG5nFe/LEd0V58Phq9MpPcwLnbpu
         rDUkZD5pkR7PyI/OEg/opQwr6dUYlZZ7xewBjPzb1pwuKLu5j6p9+NK69qk5PNof1lcS
         pz04/2+f5uyg4P4EcQ09koeycszFFuatrBBASXwqE5yFDkNez0/mAyHkYBGzqV6cuFHN
         Xj4vGrWmrS1V5YrhsQaGdp1CfgGwHJaaIufm254hvM5W+8tsIAWaUTTaJuMyxllxP4Mr
         qi9w==
X-Gm-Message-State: AB4q+uHXqWXPkWws//kscUxhy1p7YObFaMf55kW3ivVw8esoahpbm1MR
	0elbGWbbq9iG6axCjGj+ytBr7rUVA/fmVoEUL9gLOhL1TQhKMne67tFktoNys1fXe61CkvLFeYk
	1B3Y=
X-Gm-Gg: AZFdTZeNGp20XJN2oP+fNQq3Hehv/rHK3xyTZLPzWAJQ8uOuFmitb+QDwIpdoNvhCl7
	4is1a3Tfrd/eYiDSzRRUogVcP2/fR7gbg93SdS5yloKTpdJEFxV43esNRWlhhYURCAZkuQ2cpxa
	MxF9xT0QLcOYyrr2m5X8xziWqjJUFfTA/QF3LmXLmAY575VZcfc188SmKoHRJHRMq54+BcVScAg
	m/vkUJaSKxPsWhlyRx7FhdpEj3oRcOU1j6VQRyNWt57rN6NnYNOt9gjWvBc06QbbouCXnltGsB4
	b/ptlspknk5bMov6ELI+ISfoKUbxPsUjYkJsHKujz/ypCTak1uu0qA90SfJgoOaUelBiprSe9ot
	uVTMhsWFt3LVKbDEwINoVRxZnHTLowbPMabOMbzcP0NebPaeO3AaFk/ekm5OIIfZ4us4sF2gOTH
	4LGVMjeiwemEHLn/x+JgekEz3tFPhJQXGX5QBn5oIym59JOavsUMwSvZZxkIBemOCfeIxfaNj8k
	y2NRPDtmCVe8goXc4h5PYcFZL/+6LO4dTe7iAVkhIWwjCeXun59b7AXE7XNzgwFyAlgL5WhMniV
	ou26MvtNvWEWxbnAM40wuxMyzvtAk8EL+wsw7NamIVuG734ZosH5+exvtVWTJv2PmI8=
X-Received: by 2002:a17:90b:4990:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b86f386dbcmr2075123a91.53.1796795490954;
        Tue, 08 Dec 2026 21:51:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0d29bsm458555a91.6.2026.12.08.21.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:51:30 -0800 (PST)
Date: Wed, 9 Dec 2026 14:51:26 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 3/5] zsmalloc: add deferred threshold compaction
Message-ID: <axjsODvuWxw3UVRo@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <20261207115852.49249-4-senozhatsky@chromium.org>
 <sashiko-outbox-256374@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256374@kernel.org>

On (26/12/08 11:59), sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can cancel_delayed_work() drop a compaction timer armed for fragmentation
> that zs_compact() did not clean up?
[..]
> If the workload then goes idle, the pool remains fragmented above
> compact_threshold indefinitely until an unrelated partial zs_free() or
> manual compaction runs.

Not critical.  I'll see what I can do in v4.
