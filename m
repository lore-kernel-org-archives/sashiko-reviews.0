Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703801;
	b=1SuTlnycpaoDoRdXabh8l6Q8kny1o3mjcqmPmEL0HQffztcFWGKBIHrbvJjc1muQeqDE
	 2wb1G7F9uwgymkAId0BCOI+SBK0Zm1X6PIuCEmz2KGh+vQzT7bxfAS+E9tiYv6/N7hDuu
	 381ZNMdw7jhdpYeud1t6LNfq611/nhNUVC7ENwLak14SbGXfnQoHDS4Yw0qfcWD4sV/V9
	 CbWgKqzBimFvLMo5S2SvAtdQXP3d+Cp+8+Q0Ox3u8nEtSH5GU4hKZl57IV5RAvy9NJNDX
	 NK/z2TuEbZ0mfp6li412pBtXSUDZ4wF5u1APza3IvtwZC+KrmTCR7DJebJAJDZSmZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=186mciZBVW8lxPBdy43Vm9RtPZIuRreIM1VNjzRd2Wg=;
	b=LyDVdfuYJPibfcGlfabSmfKNegsc0KOyKObP5H4rVgP+1TSGLMvkqmhUymeTV5xPnjIE
	 B6J0PAml+781rYAbZgS/sUxxYMwwWOwzj1nGmcThYkvcFxnjdUmpqYRfi57U+D+SriPqb
	 WvobDmnatl2sLTZP3IsHGQUOpzQxuUBy4FdgSXbP6TrbYgkIFO7WaU9ir6DdnxvmQ8DfB
	 ynXGUdKvNl4BZlzOFcZmb/Y52qWStUTR19CgQ9bMoxaiYrV5YsNbMGd7Bt5TnzDwhn0aL
	 d6VYsHaz8mmHp8ZfJQFwSfLYsrcofjrfQ2Tj7JCbBzNSXDhM9OlRws1c4+yH6DfcSkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yQi/1dcm";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5522B606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 04:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5522B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQi/1dcm
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4825484c88.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 20:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703800; x=1797308600; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=186mciZBVW8lxPBdy43Vm9RtPZIuRreIM1VNjzRd2Wg=;
        b=yQi/1dcmz7rFI34UOoNcjqMNTReI9zmrcBobrbClCCy8yt0ebCjZkuL6RoM34Rp2ie
         W6QgfAGhFD2oJ7oKHOmZcqW38jE4DYTrUuJPWh3jJloeOfNxTxD68vJqo0JdF2LLdko2
         4kkYmvG1n01c2n1orTF+z0B+KhO9w2u1z1RJokGxyA5S5fkBpH3iUA/9/Fs9afPLT0a0
         terachBXLIZrKO5lzDlMpJgwT1g56uQYmLwWwK9rzTruXnG1MR0lLPkmZjo/n/dFKVJJ
         S0TKpkNXRNK8fI9XlhtZWq1k80QfGOGVzXC7Ngq/OeMsK0oWLF8BqsIFQnyn5twxgxHk
         C1Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703800; x=1797308600;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=186mciZBVW8lxPBdy43Vm9RtPZIuRreIM1VNjzRd2Wg=;
        b=SsDr/jPUjC+JdZoguuXj/0o6K3ZXzKEok3dBngpvqJQjZ6/XyxAHclFuHt0vYFGCEL
         sYEQMcBRnc09DPnipsQ4SKV7DXMJ7UogZbYOwpx9TgqfXpF+OQJQURjLxXs+3OXo/IXH
         bVxr4aVr/TdYtQS8wiZswGhstZAAB35dFRPnw3W1sS+yY32g5mRsBjPnSZuzFNQw9dGb
         ygWCiXwRrNyWB+xbWaERHI82aB3DIgAiRvvGCI2BvDHtqoekTMASz8rZoRFtZiB0qa7/
         hqXfoP/5zelcVkdd+Lhy/1a6JDjZJzUgzS5YdpYQgGn01qGVewuC+xXIDyS27IO6fU2s
         NOqg==
X-Gm-Message-State: APuU4Z/CpCJgf1fCmG7X3Zgq4LTrg0G3d3Mh2DnS8+lBNK7PSP1aXFpu
	Ch89jmO6yUCoajJ/y9f/e+41VQvFEycErm2wONKCLL5g/SPvhF3+HJzt
X-Gm-Gg: AZFdTZe5Gj02Xrwu9DoakzAjtVxnM2RIdaIvQrfJoud/MMPRex/OuJtD6EsjUkf3GaA
	AAhq5P0PQD6fvXX0AARCgiDDOH49Xjb3Bf6Z+NA9mwtRO1orXoYtmq78QMuawww0fINnOjM5Vec
	kFfJTNFv4hp399K3NsZFcIT4u86hy40VmYHRICY1/Jh89bpII417tmLDyo5IR5fFUmzCabGhrfW
	ah9wggB9UraMCf49Gvjp0bhjYenyyjprEhEkTDEu/jUxjzcgux4ho6svOw1MbwhJCbDVd527OtJ
	88jMr1kMGAPCqwuEgAPKnMKKoAOdltyY9ZZB4kK0z50xsE3rOpUwoGKp1A4RundY2fftHbpUKJ7
	em5NLSMX2yyQdt4Bn4sg8Z0IfGmxjFjy1oEzSIUjaTKFnNkLOQd+lkvBljPZgPRk7wPQfonIUMT
	IJmUniTSAvW49IgPoTk9Rz5Q1Bk1egtF87bzdurQ/13dRBXOcuv8LGYQPTP/aDuKuQSDAnPNl/G
	pHORzROe0XqQRH0TXb1GbnC4lW2KJ9coIpgpwbCOAL6iN/bkZgIxImXbtHV56SnmXvHOIEePszj
	uo8gd44lIVEgz5I7J0KsSKIuK/qsfeZ94PY9qldAdX6K0WWExFStRGLQ0pah8LZJm4UTZQ==
X-Received: by 2002:a05:701b:260d:b0:1ac:f84d:4036 with SMTP id a92af1059eb24-1b5d7103779mr9904206c88.9.1796703800220;
        Mon, 07 Dec 2026 20:23:20 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c78:e592:4d79:e43d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm37645346c88.12.2026.12.07.20.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:23:17 -0800 (PST)
Date: Mon, 07 Dec 2026 20:23:16 -0800
Message-ID: <489adbe40aec601c50072a927bb419d3@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: sashiko-reviews@lists.linux.dev,
	linux-input@vger.kernel.org
Subject: Re: [PATCH 1/2] Input: evdev - convert read and write to iter based ops
In-Reply-To: <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk> <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk> <sashiko-outbox-255223@kernel.org> <9fc769f4-fbaa-4400-8c80-47f92dcd7d64@kernel.dk>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Jens,

On Mon, Dec 07, 2026 at 03:23:15PM -0700, Jens Axboe wrote:
> On 12/7/26 2:58 PM, sashiko-bot@kernel.org wrote:
> > [Severity: High]
> > Will in_compat_syscall() select the wrong event layout when io_uring runs
> > evdev_read() or evdev_write() asynchronously?
>
> That looks correct, but it's not new with my change. A 32-bit
> task doing io_uring reads or writes on a blocking evdev fd has those
> issued from io-wq today, and in_compat_syscall() is never true there
> either. So that case already gets the native event layout. Separate
> issue. Doesn't mean it should not get fixed, but it's not related to
> this change.

Before and outside of io_uring, all evdev (and uinput) reads and writes
ran synchronously in the context of a userspace syscall, where
in_compat_syscall() was reliable. It was io_uring that started executing
->read() and ->write() asynchronously outside syscall context without
preserving compat mode.

If evdev is going to be driven from io_uring, whoever added that support
needs to fix compat mode first instead of piling more on top of a broken
path. Note that we can not just record in_compat_syscall() at open()
time, because a 64-bit broker such as logind may open /dev/input/event*
and pass the fd to a 32-bit process.

Thanks.

-- 
Dmitry
