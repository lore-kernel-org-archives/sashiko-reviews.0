Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678834;
	b=pjv2rsimiOqlWOVYqsoEtpWNGezYNpBgtAkN4hKwtbSQP1q0QRARPhSNC4Xks9crPKeW
	 At85KOhFhoYbHPuuLdR4xL20KWcKG36Xnaxc/Kl6G5+cbcQDeZq2MsCG3kHjV928izWw1
	 1TD0/x2+o9iXw+f5rM8ff7Vdm+hMzvOQfro8EG2kIiLgs75am+fIDIPmGmDKDPLyJiScH
	 qM6KN0D4igrw3gf1Q/ecWFfXgwoT1t/BA29sEFoOr41KivPiwU77JEiE0oHEnR35U+fCO
	 Xi9MVEFIGEBPVTmGTKj0NQ3OYUqShCC0yn5rhjp8heHQzhlho66HBECNO8hA5Ii7N2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
	b=ZhMt6+u6k39ckI1kXat1vI6tWjjvOGVTX+O0X6NsfM7MmcxOm9gHbMP9M6r0rHYj7rix
	 5Mb80g+sXzEZIqeSBmSHMk5gyyArtcfFWmfrGnrUMBbBbFOVy3+RdZ5y0gdLcXff9zugq
	 yIPIImhbuopriK2zs5qwEgFbZxkeBfsXb1LE+FDXY7sW0ibcHQ62M8v9yiVWBiM06BEJy
	 rawj3Gqw1gZ6tPxmhk1qZ70vnsSgSE1kC3YxdE2OwK3H3U1lz0bETsCPwikJ41JkBSE4n
	 v5Ac+e9g9NsWO0y+L73aTCmkyu32b5dEYgbQUeHpE1O5cXlx+XzIMM/+EPHK9oBO8AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1temHf5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64CB606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 21:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D64CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1temHf5
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9217fbf97fbso41964476d6.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 13:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796678833; cv=none;
        d=google.com; s=arc-20260327;
        b=hDmM7B+aaIPPa/DUJ0YYVRFuHbx+RfMhvoQ6+vx4OLRR7qLrhGf00W1iAMEIrHx3UT
         hZZb/QjlwemxRf3WAF7bfgLelGjM2LO5LHLFTeFweoxxpDVU6GyJNQsQSNLRx+ZzTKfh
         mqC4mDAMIFoN8YdxgGqL9UGgHim8wEeKAD46mDdZMVeKhNrUSXpZToMqssnewV24Nw7S
         cZjT0cRLxsi1l+6NxYxAGZ/7h0pv51cBLVCp9Y50qUO80icnYIkVhPpre5ScwefAL+JK
         B0dmJ9Z/H51FvSFSJhnwltbnTSTMBue87B44I8SVDY7HLlyzojErhtrbNyN88+1dt+T/
         OAtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        fh=8nWonvdU/k0e/zNtP1UpmJHQ+Q55x2AbRJ4BsvQkanA=;
        b=GYcbatOJ1HlR54d9NPihUDf+5t44YYfQaIt4JQCmhfjYO8uk5e+F4gTIhoEbSBilSp
         C3vz8MScbAmGehiQWsI1kvzBtLxCH5D3AbDVQZapdi4GZtxRBBnKNeK0oWe6Ni/CZeus
         m+2mX0vVCTBdEqiw7hBRKritNzLvFgUxLXwWFZ8btFTaBKYexgocoQwFRaV/+z81jc/L
         pFyMcA0ax1U2fEDEgbl6deBadwnLDVOXwPi9J7MZOW+vSDkBxDIFGXNKwQwywHglKClU
         ypFu1vYB2SA4lVFEr35s31Qi5Ztb4hM7nOqK1PhOzzUhldWlpLBD4NUTrPo0/hS8jraA
         vbbQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678833; x=1797283633; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        b=G1temHf5gj+lTVm73hXiCwDYema2o5mB2gnCcjZH2Kk6QLGvcR4UQNpoElCMGs+/7h
         2lelFaIAF51oWApAsAwcTRN0Pi7lMRfOJCPSgmCx0e5/ZI1qCkgJUxcNFS8cE4TWNenc
         s8EfdOuXsJsgXtWSj9SYK9Siq7HRA1omnxSNhdfOaLM3gVyQ60Lqn4OQbdyFzhVTOEAr
         61kbNqcEM8hQZ1cGnumnEV8khHVNNKmMRA35oRvCJHoyYrCsLs0J5K+wEPUpFX11Yo1E
         3Gsbmd7WoZXT1+Ydl/PiQm0758ckT7/0blblXuEXVe3PMpJ2TP0gPmln3yrhqPOhXVED
         9AaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678833; x=1797283633;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0Ca70idOeC9a6yX9I7vq1gMObroM5J21StHtdPhumSI=;
        b=erT4A2Z3nRz47XjFFIS4wc0IW1/D97FdBXGbtB/xFlkl3Ulfxu4YVcVk2AUWEszism
         CgB9sGzpHn/lJM5rOXDD4Re89qA1T0UDJ4poaMzYlgaouNkoAJ4MUXDBp6xX7ORCMxUa
         W4xUX9iovNOP7PwO0ioaMaJIIl0wXbzphF3NmYY4GLeLBtV/c1dUpzTdK/6eS4Gz2JF6
         hHtj/DEU3T12ijJtDTMdQhwQ1NTwXT/g3JOwBXvcJ/9txcw0AxXFhMvdd9iJdTe2kDK1
         8JODoeuRXmNZIJJy8zGuaq6VbBGxaR/t6ktD6M8ucwncGpNpZLVwZu0Z2A1OmPZXF9bU
         9E2g==
X-Gm-Message-State: AB4q+uGPQXDt2Tx8cyZ0baR48MGD+6CkOluOrMHgQy0xo1k2CVdTdpdI
	6fnBK4EOdM7KYQKkBDIAVr5Gy1s7Fxao28J6mi94ulj4BeFC3baPKFoY8GdeP7FEjoWSOLLceoL
	F5gRxDpSZN111AZ9G2wLBQPEVoIOvyTFDwb3NexwPBQ==
X-Gm-Gg: AZFdTZdpreut/6OT96isabKkQon2XFghDkZeXdlyEFzXIL42dTEwDF5psxu8eAH/xnx
	mXeNdU2vFGzLF1MMP1HMD14FCbz1XRQfOijZ8wulF+WgxPeaM0a7rvVPX3NmgYR7F+9Bo7GoN1C
	37KIRROU0/lIVqvQI/DTpfI6gunLwd9piQDsV/D9xYGLmo3OLx2Rde7+ITLp0VDTBg8q/BMv+jZ
	tJvNdAIEWG64onaEg8cH19qXp5QvZ/YDmApWuWjoIHaglfpnsrbt4Xahw9/k2LVlAAL4zNBI/Cy
	Z8+h6cldaSttj4SwqNosgLPOqZAsIMBURnHvTeCnC33B0EoDBS1yNtIc1ggezzDTVExABmhJJ9B
	LcXWBwmdNNERcb4dlnc3l8g7d81JHHcQ1M0/b+T1iEvi9BKYoYWLsiw4hX/pp/Kt0OQxzKs6f0O
	fWJoKi0EfvCpmxLfKOcnhoZp4UQ3en2P7gqXbamPouI030KRXYGOp+/H2teWLzE66NTN4SU4Lq+
	T9CVS/eizFAewihUAwWvIp9K4xOiX4SBf/5Lq8LOYYYNp1Hhk9wwfRf2w==
X-Received: by 2002:a05:6214:5905:b0:921:a6be:8f56 with SMTP id
 6a1803df08f44-921e26a431cmr159267586d6.57.1796678832701; Mon, 07 Dec 2026
 13:27:12 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207194052.24897-1-ms1qaz@gmail.com> <20261207194052.24897-3-ms1qaz@gmail.com>
 <sashiko-outbox-255057@kernel.org>
In-Reply-To: <sashiko-outbox-255057@kernel.org>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 7 Dec 2026 22:27:01 +0100
X-Gm-Features: Aa3M54rhJpVgBHA7D7TrJhPDjdWqkhF2KOGjkmQF4GD3z_Exn5889TCTxba_Ce8
Message-ID: <CAJVRaEVvRbZX-KJdwN6QBA6GbzLsxyLduNe4aAFk6se72BnGcw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] USB: serial: unlink read urbs before killing them
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> Can already-completed read urbs be resubmitted during the usb_unlink_urb()
> loop in usb_serial_generic_close() and usb_serial_port_poison_urbs(),
> forcing usb_kill_urb() or usb_poison_urb() to cancel them serially?

They can, but I couldn't make it happen. With a CH340 receiving
continuously at 921600 baud and the port read until it was closed,
usb_serial_generic_close() took 1.0 ms (1.05 ms max) over 60 closes on
OHCI, where a single urb cancelled on its own would add a 1 ms frame,
and 0.5 ms (1.2 ms max) on xHCI. Blocking the urbs first gave the same
times.

I'll still block the read urbs before the unlink loop in v3, as
usb_sg_cancel() does, so that none can be resubmitted in between.

Mateusz
