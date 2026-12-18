Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603443;
	b=MiWMcr0yFlsuT4AP1TZM5y8MW4XuifWsy7ZC0Ma0QfHeW5kpQxQWskx0P81pz6FVtbDi
	 kHJa2vdmmUhlzR3cbCnaS6buIa8clb8m+pXm09Ch5A7bIApQTGLfH7iN9nLTFhrTd62qO
	 RbTge9ZaWTyjTiIH8c5LllIpFPBNnJ69eh2eaJMXp3YPcTGh/P+2yiI2djsYppBj83yrG
	 djbWrx9ZKkWW4yY60rwmdlFkHefvBg6IjrmxomM+A8zh+sTDG/v47bH41n4n5PYbMwXhW
	 EHitHVIng/0st9PSBer6ukDpxSz9Tn2nP2bE1UKjWPGjeAan+zpxdWHH7KRAHYWIaOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
	b=c4Q0M4iFcD9C/JJMX4QPNlSqwdKGHDjYuN/5gwQCOxMxS6NM3rqmxgCxFkesR0nwQZCS
	 Xh7NucEyj/D4zd2tXAjgtkteGXfgo29XiP6htLfBqPP3mN+2yHn5MJ2/3aYHqiJ9r4y1n
	 NJm45Z/bQatg4/UrNJYKKrmgjvHw/CPq7tuQ9B64BJnSdtxIRoCDo+MiVOCTpnEd7sPJ3
	 4bWMXJS4dq4rM8KHXe+ATdunFLLqbS+PBRjkBBw4HaL2UyUwSbvYu4rHlTFqdv4QBW+Vm
	 2KKLb00ImRr5nmoZ84licsUGyIW7omljJYfG2OyBpgSmPzTHIpdqLaoVUHZzBCa260w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CuaXn3x/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE69D60A262A
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE69D60A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CuaXn3x/
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1495731f8f.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 06:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603441; cv=none;
        d=google.com; s=arc-20260327;
        b=anpBd+XlbobVRsXxgs8opPl/ut3bLyzorU5VPywtNoYOR46TuCMhMrhrCJrrsBpHj8
         M63MD8hHOadTJkbmv0BhRazyDyLiZVoVmCRAGfiDFfv+nru5E0jby8tQkE92jmOZUg+2
         d8+PYYJulCxc+e7p69anZVauXwJPmUFNTPQVJqxn6rvlOENSIki8MQWnjS2/YaBzfbxD
         4d5vLy7NLZtmN/rbcfYsx9N7dy7JV3yV3Dsn8syzn0oVmTTSokF38BwtroeYfxm1j/J9
         KoAlxjOA5MgDTRd2XT/azvjfNu6nGxilBr4A9BqP5XatZtwpd/MhfCu811OhkdkQQlHJ
         GyGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
        fh=JFmx/fDqWChNZdgfuNZOEqvxsU1yzO3gd0ughNrxjcI=;
        b=f6HmRYryQWRmUaKy6Ac0Bjv+S6qrdPABx2yD3ipY0+GSBXTSOYfZl4h7sOzrzoC15Y
         6Uctd7mVAnnL72nGnBIs2HSYv6ZOeeFlqL5efSnYDsOMlmlcNFSOS4vVBvqFiXcu9yVt
         RLm4nF1Joi4artanJkQihxeyURhRyFcMJ7ElNon2GT3YiKCRyjJx6M+H80RVlxYs2S5W
         NUicCaukr4cKcREdPEKRc7O+27HlM/0k3eWL1/GSOjiQfXIpL/WtSeL2w+oqZC/CaV5X
         TkZbaXC/UAtuqeOMKkokBEK/wpe0tfnxjABwQiKwHO9/uXwSRenHI7jjc30JI9VPpYuM
         uIqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603441; x=1798208241; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
        b=CuaXn3x/jpedwpxGHNAqQWQq1KBD67TS9IxBKw6vKFRIzz5wadp2Jsev4MPERCzQDF
         21Pfys/5+oVsZNmIZG1bjYRb9dblGl6WJrYi6P0JDHRgK4jUoyiuEy/58cbV7P74NHvU
         tLtvh8LwN8+E0DZkA1BWwuWhGF8Ou6UyE3bD4FNNUf5EntolALk7q5pe/KkfmtVf06xZ
         X1wYWSuIs5//6uDT8cNF9wH+OsKR3AS54vVmUQIfjH8qnzw8TR7hprWUqvyKKznLJgda
         FKfSQPpEXnYGikKxRZOI+gAXVL+iWp43jswtgwuK5RBVGnhJGxnpopmZcrQkLhlcbbn+
         Sc8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603441; x=1798208241;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
        b=QgBSp+WHfUv5Cq5eMf9ZO8F2sOwQs84Qx44LIoWBgH6UE5YC+Xrb1DYB+HGoDptGf1
         cSQYvKZ1ow/QNlinZnpU0WpZs6Rn0mRKmQQ7pR1JzKz9x8Nbk9B73Hxu0eKbC4VATkuF
         Zv1/WXqX3VlXbplLy+w+PnVL3wtiSakDZRHQlL2WAyOoyLxcISeL4kyGiCh1GGWrg6tr
         cnLrBa7jJ6jkOlx1j2U7oB5oSKkM7ySGbZXv4j2MNvmjJR6wbk0AStgtCGZtb1zXB5c0
         7lwbCUvKCKCGJsdWBo6ZzdYtetSCBpbaNrsWUpqQVW5FNg+SycjNniqZtzusF+dcOrw/
         r/3A==
X-Forwarded-Encrypted: i=1; AL+hErHAXIWkDH46srScVECq9jgaNsOWxRufwP2CkY/aTe0MkkRZYTwGE/GIDrdg5IfWebim8sjWCZV7P8KLoumSQOo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEG9jYnNUF3eXyVorN6X4r4aDIV+PbHF4VPGaCBNEen05MCAKF1
	gzBoyxTB1mnIM6qK4Th3Z+QAHMoKuB8VdGUIBjxsshdEpIuiMMl9GnqP11C9I4AwelA3GkBnThQ
	Zlg5ZJyTDKauyIPsl5Q8wJ0iYSehU2is=
X-Gm-Gg: AZFdTZcANAuoZG7PYRlBaotzAIJpvYoAjwLH3T+ByYTJkPBb/sUAqmM0mCNmniiwm0h
	mUPeTZY/1T2mNJZcP3qmPVQYMLcz/P6SCTtlz0mQtXIR5ALHZqEdUdgBAQE9eBxWI/xqm2+fhgl
	2Aqt/5LrZ9SdwPk3icRAjeiau7MeumkaX2h7E+KgiC0QC+zci9rnkm1qWQA7COCOxNhRO/xAMVz
	B68GedFSq6Wa2UPmHpXz8LZUMdm1KbMdZ15Db/kFXL52SpjKFOGD3KCP92+v938J3HfJgG3Y4T3
	7+oGPDZ6mBZytvgthycMiZmSxaFNMsu3U4AKviksU3OnGD6t9HCtx8wnaG/updI5V0qQ9uV0QK6
	+UI4xYHM7ZaicqBO9RQimExxFF/UkIdRgl47uQaZfFwTDXOuWi9jUqKa5WCDhu3s3Ov090BNIVY
	OFo2byPb7Z6rXTT89T4G3Zae/MUmKnOub1BF3fgQ==
X-Received: by 2002:a05:6000:26c2:b0:4aa:2afc:e63c with SMTP id
 ffacd0b85a97d-4ec1f1aa507mr9268501f8f.38.1797603441127; Fri, 18 Dec 2026
 06:17:21 -0800 (PST)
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
 <CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
 <20261217002821.6c89442a.michal.pecio@gmail.com> <CAAZvQQ66WtQJb2OMaq+B1VOnvZU8eq7mpeXSPtkN_kJQBSL2Ww@mail.gmail.com>
 <20261218110541.143cc6ec.michal.pecio@gmail.com>
In-Reply-To: <20261218110541.143cc6ec.michal.pecio@gmail.com>
From: Charles Yeh <charlesyeh522@gmail.com>
Date: Fri, 18 Dec 2026 22:17:13 +0800
X-Gm-Features: Aa3M54qgJ4fzLeBDR_MRzYo_FkjWYuuchF_3S-hL8nkIF71dqSSrDyDR6cK-nL0
Message-ID: <CAAZvQQ68_S+jo05Ux7Vmp6o75Q2oZxPobgHBeEgzi61HDu4oqg@mail.gmail.com>
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at 1.5 Mbps
To: Michal Pecio <michal.pecio@gmail.com>
Cc: johan@kernel.org, gregkh@linuxfoundation.org, 
	=?UTF-8?B?WWVoLkNoYXJsZXMgW+iRieamrumRq10=?= <charles-yeh@prolific.com.tw>, 
	sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> You make no mention of host controllers involved, but I suspect that
> common desktop controllers have been used, possibly several different
> types, which would point to the hub.
>


Our customer provides MCU firmware update applications for Windows,
Linux, and macOS to their end customers.

We believe that most end customers are likely to use Windows rather
than Linux. However, we do not know which Windows versions
(Windows 7, Windows 10, or Windows 11) or computer brands
(such as Dell, HP, or ASUS) they actually use.

If an end customer's desktop PC has sufficient USB ports, they may
not need to purchase an additional USB hub. On the other hand, if
an end customer using a laptop needs an external USB hub, they may
not necessarily choose one with VID: 05E3 and PID: 0610, given the
wide variety of USB hub brands and models available on the market.

Furthermore, based on our current test results with Genesys Logic
USB hubs:

A: We were able to reproduce the issue using a specific 7-port USB
   hub in combination with a specific MCU and a specific firmware
   update application configured to operate at 1500000 baud.

B: Under the same test conditions, the issue was not observed with
   the 4-port USB hub we tested.

Although the root cause of this issue has not yet been identified,
neither Prolific nor our customer has control over the end
customers' operating environments, including their computers,
operating systems, and USB hubs. Therefore, our customer would
like the Linux driver to provide the same validated workaround
as the Windows driver to reduce the likelihood of end customers
encountering this issue.

This is the primary reason for submitting this patch.


>
> Well, putting this in the kernel is for Johan and Greg to decide.
> I have readded them now, becaues it seems the review bot has dropped
> them from this subthread.
>

Thanks for your help.

Regards,
Charles
