Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418125;
	b=TRKMYKlYmnE14Ne0MqZBPEPijoR+918dzlkBGDk8rfGafNGTkzL2fkVqDO2Hft1jexXK
	 bJxCCYQb550HMf3taLZSdCe8j2utJCOMnR8u1EYwk0+QQCHQCMy4zQ79sGTnsQFd7j4h0
	 ennKXBfK2rI6yVYk+yeOPELqEZz0ATI4+j4Xk0Cs09qv/G53xDIQx9YLzUXOXHJHEBleW
	 zpYF94k/vGPAEHASLSovEs8m7UKQWK3regOI7BuuGLzXh8sGYwEbfVeoC8PjLgz2SAbaQ
	 FB3SKpChZRePe92EPLBljGREbTvYctL2f5IljPKBUJ1QKJZeRbUUfBfRxWbHeUmwKSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
	b=iMTWcMSJKZLbCBik61dwWxgpNnDokjk0tvXVlTQZQv2QP6DHXAvdz7Hg4vbT5pQ7AzM5
	 blA/pOr+YSNccWcYwyzVRsWugTUFIuL329RQ1/4QUoIeJ7iW5bYLITZiqsoZOpg7nOm4Y
	 cMt+q1qZ4REACmq06VP5B9qWs6390JWkHsPT4wBlIjpzvPQMszZzaUOaBobwB3bNvyhk/
	 jv5TV/5MNnJH7A3G/PypnpGjj0Ea061a3SRisoueHSHf7O66XOMf+T1t+qnpHccVMMtZU
	 6cGUiReG3OgPHUevX+q9/vd2FH8veOW7m2exu7SdNB99poh8dPIt8dOqMBZ2Q+TZe/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz5cxX5c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC4B606A321
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC4B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz5cxX5c
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so166705f8f.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 02:48:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418124; cv=none;
        d=google.com; s=arc-20260327;
        b=FrW8rGYgyAkSWGWRFWZppeB+fvXsp5BBh91yqv+gNuEMHo4e+L/GfQnaRStwJB0Qfw
         Uv8W52RK4yAhBjkKHfi2KVn6O5t2FtE8nEWnQf9WhtuxKz5KBR3SB3B++ZE++QztQu/J
         QiNrdPMp+pQ3R6t5peT7JqxLkvxRp1MJJ4gnSxpBHaJsUXrqONu073ZAuKLoBVoUUOsr
         GpnA2yggR2RR9xTZRc4LemxVzIwycCFNTh16oYLdbie1I37JrUPlHRI3K36ezruVpVBg
         i3Qtz0toaCmKyrzX0jCZxPmQKmcpcQqWVgYyUgEwzlrM9fZigJDYmBhU35u5SZz8Qg0F
         wqyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=PQ0JjO5PWUVWkWZXNZcC9ZC+PBM13bAb0j6SjROgaKlueBKOxNsSc5I2VlbN+eKkv9
         pCIlA75APkVMGHKhn4WkukYTGK8qqRhciIGcZa2IkAFmDwXCaaKW4MgLRBiWOkUbKOMZ
         aQUasfscC4d4I+JjIzZezdg8l5dCquaLLhHNI02n1gI9G3CPRoXfuSTzKmhzFvY930E1
         OxwKEjn7wqF3SEi8D9v/CpK9HlaEoEopQh6CCaLP3ccaTnA/tT3lzj4PuTzdK02ePsM9
         69jQBh9iN6+p64+Cx4N0/TnQQmFJrEFP0filHn2W751IK0ACXMVVGG+W/7IKMH0su9nR
         /ZvQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418124; x=1798022924; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
        b=iz5cxX5c+L6+FJlKxwTNtbywMbn91piadew1NHpt15mEBx686FJN8i/X7pDDtMsR3p
         gEC8WPUeOO93t6U/46E3y+qHs99rB7bAauCITxXLpCBXKj+Q6VvtrGjsKVe2r/uStyOu
         Mw/oYFiyCs2X2CR8ie5TzmGEnzfS06VLGCsUq5HegRmUPIM8wgE4hDpdr4eulwG5T6yl
         EZHg3xcptLhEMdrLyAHqJMnniUd/vXfA/+47LoTRklu3t46Vuh+ay1PbW8h15rdPWwXe
         zVdGQJWsPW8j2YUavjSawN5YEGy8ycFEVB+1qmPxTYomIIwfg0ulcC+B+SoVNxwfHnlK
         pG5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418124; x=1798022924;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
        b=WfWeq0OxDrL9lGeE47ioKgIiUuRwKzOYw5q6fd1EMjXdFaHuV1AZ1k1sO3dQpV+cpT
         l4M80onOOkk7XWIpfD/6CF/qUcZMKducskGx+J5ZfR4CchIh62TVvLZO3BQkC/prNgvh
         87HEKW2vM9rLaCSbELHONnxgtZAE62+4dy515g5W8nHrR0hoFxHRMJOBriKxUKvz+Y86
         5izjNGbbIp/HKBGMMLhRYk2dmr24bG43ZSVNLzYcA+0cEK9L7Yea2rtuVR0qYHN5DM3O
         zhZXGnRhHmXBPjcACr1gYXrNmRUVMEq5yYMr7pgUc44C0SgU7FBp7Ep0d+QT1l75ZR4M
         SjSQ==
X-Gm-Message-State: AB4q+uEy18wBKlXkmnyyntD5WRdd1l4/R52Soa+LAVDtqraK2yvqBRio
	LTVxNQLb/unzaWVfeE3/IqGEsUIn+IGvSVTZCGGMjpeJC0+g2CogXRmj8cQrI92tB/5GIfXu3uD
	bkDcZRQ5j1hozRCJFtfmJynhlvjxo0TjVvFMs
X-Gm-Gg: AZFdTZdPT+4CI8ZsHI2zQaGSVPHnfDDyb0YY7D4xyQadXHmurCZBhfgm2b/NHf/pENU
	X4jBt1UdZg595I0Ygmfj6qe/UfAaHf9wCOX44n5WhBUKwgB2GruQUkJ7WJKv//xkXoZmmdT/44Z
	x4LKT6hzUvpuo7Ki1PY7MsugY5uHseJmSnNUIgNKJw0Ngf3fFv1svPNKz0rz1nvy5/nFbjDg+Qc
	O3H4BoGkNtFfo1Fn4CQU/vx5q0yURwkuJpu00aHvrYXHUhFbru2HLNNfxTPtp+/rBo5tHDFl33j
	bVC+GZ2AbcgDlRhOMgcgJUs+LhUOkL68LGCbDSSXyTELV6SO7/IXiKQcQD8l0mjjvWBU7F0MVeX
	ouM650RvcflXATpaxWYVGnEXGFikHHDT/yK2x5D62gF/Th/xKmI4YWHs0xq0=
X-Received: by 2002:a05:6000:288d:b0:4e5:3ff8:841d with SMTP id
 ffacd0b85a97d-4ea7f47ed87mr2876909f8f.15.1797418123646; Wed, 16 Dec 2026
 02:48:43 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207115609.384-1-charlesyeh522@gmail.com> <sashiko-outbox-253985@kernel.org>
In-Reply-To: <sashiko-outbox-253985@kernel.org>
From: Charles Yeh <charlesyeh522@gmail.com>
Date: Wed, 16 Dec 2026 18:48:32 +0800
X-Gm-Features: Aa3M54pYORQF-HT-qMKbne48hHHzrtEdDGEcg4s5EA2B8-UBNs0Ap-ZJSGEWHTE
Message-ID: <CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at 1.5 Mbps
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the review and feedback.
Please see my responses and proposed changes below.

> - [Medium] USB: serial: pl2303: B0 clears bulk_out_60 in
>   pl2303_encode_baud_rate()

Agreed. Setting B0 does not necessarily change the actual hardware
baud rate, so clearing bulk_out_60 may incorrectly disable the
workaround.

Proposed changes:
- Move the flag handling from pl2303_encode_baud_rate() to
  pl2303_set_termios().
- Determine the workaround state based on the encoded line settings.
- Preserve the 60-byte limit when B0 is selected and the hardware
  remains at 1500000 baud.

> - [Medium] USB: serial: pl2303: bulk_out_60 updated before
>   pl2303_set_line_request()

Agreed. Updating the flag before the line-setting request may cause
an inconsistency between the workaround state and the actual hardware
baud rate.

Proposed changes:
- Enable the 60-byte limit before switching to 1500000 baud.
- Disable the limit only after successfully switching to another baud
  rate.
- Handle line-setting request failures without prematurely disabling
  the workaround. A failed request does not necessarily establish the
  actual hardware baud rate.
- Review synchronization with outstanding write URBs during baud-rate
  transitions, since updating the flag alone does not synchronize them.

> - [Medium] USB: serial: pl2303: 60-byte URB clamp degrades 1.5 Mbps TX
>   throughput

The original issue was reported by a customer using PL2303 HXN devices
at 1500000 baud with certain USB hubs.

Although the bulk-out endpoint has a wMaxPacketSize of 64 bytes,
occasional abnormal 65-byte USB data packets were observed during
transmission, resulting in data corruption.

Both the customer and Prolific independently captured and confirmed
these individual 65-byte USB data packets on the USB bus using USB
protocol analyzers.

Normal packet sequence:
    64, 64, 64, 64, ...

Abnormal packet sequence:
    64, 64, 65, 64, ...

After limiting the bulk-out payload to 60 bytes:
    60, 60, 60, 60, ...

The abnormal 65-byte packets were no longer observed.

This workaround was implemented in the Prolific Windows driver at
least two years ago and was tested and validated by both the customer
and Prolific using HXN devices at 1500000 baud.

Both parties evaluated the throughput before and after the modification
using USB protocol analyzers and actual data transfer time measurements.
The results confirmed that the throughput reduction was negligible.

The Windows driver has been using this workaround for at least two
years without any reported issues. The customer has recently identified
the need for the same workaround on Linux.

While I acknowledge the increased URB submission and completion
overhead in the Linux implementation, the Windows validation and
long-term deployment experience support retaining this workaround.
These measurements were obtained on Windows, not Linux.

Proposed changes:
- Retain the 60-byte limit specifically for TYPE_HXN at 1500000 baud.
- Keep the existing 256-byte bulk-out buffer allocation unchanged.
- Preserve the existing behavior for other baud rates and device types.

> - [Low] USB: serial: pl2303: accidental executable mode change on
>   pl2303.c

Agreed. This change was unintentional.

Proposed change:
- Restore the file mode to 100644.

> - [Low] USB: serial: pl2303: inaccurate commit message and missing
>   workaround rationale

Agreed. The original commit message did not clearly distinguish between
the USB endpoint maximum packet size and the driver's URB buffer size.

Although the driver uses a 256-byte bulk-out buffer, a full 256-byte
URB is normally transmitted on the USB bus as four 64-byte data packets.

The workaround limits each submitted write URB to at most 60 bytes to
prevent the observed abnormal 65-byte USB data packets, without changing
the endpoint's wMaxPacketSize.

Please let me know if the proposed changes are acceptable. Once the
approach is confirmed, I will make the corresponding changes and submit
a v2 patch for further review.

Thank you again for your review and suggestions.
Charles.
