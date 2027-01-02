Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896872;
	b=wrMjGbgRS9WAB+2qKGztdBPIJpZtqG1BC1n3PMawEe+6oqhM2ePeYWMhS9T/99WGSKtT
	 G8UHczxNLisVcMfifADNNoVhkEekM2R+qMJXkvC6jXOt8F2dYbj1OIYgaZiWW9fJeZtwr
	 yS0QkfDgv0zunmVSzYaSXNqIURpoysUHCxUHYElDzeqlOBubdGqj+97y9IRB93QGrY/Uy
	 PyGcVBDJsDrXNMDBbttnIqWLtq92S1Wom5+Kfr3FhYM45XEn33t1AagmW7L1ur8vu7elk
	 m9TdDRTpx9UMGL0BnJBWtf9nmhhTk60BZhuAs+SgGRMnPuGtjv78EMqMkEb5pOIBQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zLkbJAqzMFYW5Mrk1YHSYDMR0r9peMwwViY7uyllU6o=;
	b=c3OQBjKsBUaJhGgaUeR0QsamIfqSh/VFFx6PARQaxFQH+CkQURXyhccDndzNz2YLulfI
	 x8gG47LjaHlapm72TMFbt+Cw1Ngsb8brlOMDXDs1VTcb8Hf1pOzu/e3tJgfUxsYxYavS3
	 WIeuSHDWbdoKo2ulTtqJ0hArHZ2U3xc1AWfXoZL21QRkcUL4tdRd3tIjFBiUXT8R1XoEo
	 n5bmyPV14zn7B1omoHtsotsUsxGK5ccEbJ/e6uFF9Bk/XpkgHmorVIWfp939qg3AC4HVR
	 09Cxjvu6bQ8l1lCVt0ZLWIIJpqZbLLe4lp+NJR8pQeChyO+b5Pw5OeJ6jKCSMLxzx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XvJe/jcf";
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCFA606A684
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCFA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvJe/jcf
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-868850a710aso634540a34.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896871; x=1799501671; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zLkbJAqzMFYW5Mrk1YHSYDMR0r9peMwwViY7uyllU6o=;
        b=XvJe/jcf1PRX15O9GsriP5OJFxuQ2JJye5r06okzmYDLuHGFpU3msmMSb8taerhObm
         qJ3bj/d+gRT3ghFajP+pgxnbpcMJgAuRDZqD6Lybu5yOGWVUwwzm4VyNPoZkK3JNk/Ll
         GApBDeQmpvKMcji6mnqQQb2xx1p7SS0gYUisChvXhAv2Yi8DqOMd75ab9QRSkgyxCW55
         Cp/tas6WHtO3RY4BnlWRkfnQLYabQJzy8nX+J0rhJtFpjN3IBApGfzSHd3vZgg+yrbNA
         FzbnD7AM61cWCFlsGx3xzxYaKNgJvk7Gjprqm3UxzfphsTm3t+7c3Cubr//AVFhGkOLK
         N16g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896871; x=1799501671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLkbJAqzMFYW5Mrk1YHSYDMR0r9peMwwViY7uyllU6o=;
        b=jibyR0G00nVOWP/1sX+iXV2MMq4DmlhUeRtq9YEnKdymi+/Ce/mDPS5TK4BWhxyoDI
         6hIhEepuVwyz/Vo+B5DlPUlBrqhxwKBv64664D7D3fSnVAyLbbSRZ6aJ7sfTXKqX6CBK
         ffPUnbnAQ2Ucp2ZTkfhXHFKy7oDiur9RaknFKs6Bs5NK37UokNaXsP8XJEtLBKABidFZ
         z/Ef25NAimCZKGkibHJ5bFhjcrRAL5KNKVv7qjNX3auMZLshd+bwXa3TV45h3tKLps7W
         dIrVghM21lclK2oExxdPiJ3fU/4KWbf56dSBTjGXe3lbirftkxfIVWgiJ3XKepWyAIPg
         hFsQ==
X-Gm-Message-State: AB4q+uEabFGr0a+HS/A1S051zfS/Wezx6LiC2/WMpsEBmzqRHVcQevNq
	gFltN+iSzI9u3K1JYHbCvFsD+SPnbeNpKhiZqqSiFtIp4QPU5ajPj67MA27TqiBgHY4=
X-Gm-Gg: AZFdTZe2SG5voIBtVGuJ78e6Tep+pWrNFMT9xIrqobZaIALVR+Zlrc7ZpsNJXw3+oY4
	8A/XWpeZvz0UEVP8sY8Sr7jJxwIVwz7vOuC4oN6eJSXDrNh4kuZcXf6GaO6VDJFGgDAIN4GZjhU
	P9PIzHZC9KxICbwvzAZTU/KWxa5gkUwzh4R0YbElE/IY1FDbqc64wBvDrS0+WSuvzw7Nch9gYsT
	a8g/lJAI817BjBuzlB8n1SBASsgpgXZsi192prU/qjgCPJAVJmxWixftJS9jNjmoDE7vbroyDpG
	RuU5Rz+8wWPDMavmRvWIRh/GuUV1QrlWh6bwMV4CNS5eCSL/UVXT9sCTY2rkNHU+7tBPFMR68we
	rnSyGvWEleln+sHh4bwUlXDdkz4hMUq+yj1L2IYLixogRCKD0voNfsrO//OeFZ9/mdp2fgz8ivG
	9HlEuyoy9udBMOGFgEYzbPuta1yl44NY/iOU74g5RbFgSs4hPKQxVXoucqPXDvvTxx9aG9XSkg8
	Fo1L0oln99QirRSfkJoGIofozw/vD4PTEU1bbgXoOEYfXezE0bxcmwifsb+Ep7p6tNHDQ+zebnr
	kWRcmwfyF/kmozUEWvLpdDj9CsUPwfT3W6/gA3pE7pPC/lTRSFR5OIi6Z//NQh/6XTd/j36M8LQ
	XoBL7vERZonRkSsJcpC1ucPm56Zcgv++mDUHNP8550fjaJiGHm0h5xcmb
X-Received: by 2002:a05:6830:270b:b0:866:5447:78e5 with SMTP id 46e09a7af769-86683fd9596mr29806003a34.6.1798896871126;
        Sat, 02 Jan 2027 05:34:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm40307661a34.5.2027.01.02.05.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:30 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 07/10] libbpf: Support overwritable ring buffers in the record API
Date: Sat,  2 Jan 2027 14:34:29 +0100
Message-ID: <20270102133429.801732-25-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293052@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <4e05a3a6cb476401a94f1a06f2d0a61b95ad0c69.1798645332.git.memxor@gmail.com> <sashiko-outbox-293052@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed Dec 30, 2026 at 5:17 PM CET, sashiko-bot wrote:
> [...]
> Can ringbuf_overwrite_next() reuse the cached r->prod_pos instead of
> loading r->producer_pos with smp_load_acquire() on every call?

It could, but the check after the header load has to read producer_pos
anyway, so dropping the first load mostly moves the cache miss to the
second one. Starting each call from a fresh producer position also
means there is no cached value that can go stale after the consumer is
lapped or after ring__rewind(), which keeps this path easier to reason
about.

> [...]
> Separately, ring__invalidated() calls smp_rmb() right before
> ringbuf_pos_valid(), which executes another smp_load_acquire(r->producer_pos)
> and discards prod_pos (and similarly in ring__release() after loading len).
> A plain READ_ONCE(*r->producer_pos) suffices there on weakly-ordered CPUs.

True for ring__invalidated(). ringbuf_overwrite_next() does need the
acquire in the helper, though, because the producer position loaded
there decides whether the next header can be read. I'd rather keep one
helper for the check than have two flavours of it. It costs an acquire
load instead of a plain one on arm64 and nothing on x86.

> [...]
> Can this unbounded retry loop livelock under high-rate producers?

I don't think so. A pass is retried only when a new reservation lands
between a handful of loads, and the loop is done as soon as one pass
gets through, like a seqcount reader. Reading the oldest record of a
full ring is a race with the producers by design in this mode, and the
caller's own loop around ring__invalidated() has the same property
with a much longer window.

If the retries were bounded, ring__next() would return NULL on a ring
that still has records and the caller would have to loop instead, so
the spinning would only move up a level.

> [...]
