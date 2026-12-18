Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583230;
	b=NXJ0nGE/SdyvaZNDeC4rkdVOur04ONkW0qoexSytILjUrFBolTmtswRqyRqpQFzyzGLO
	 BWtNGy6W3/f1vrgGaMZXL7Nxp5/gNhrIMhruRdGnt4iQuF9RhiZASVhk214MF2bWwQrQ1
	 nrv/9t7ed6xe6lwviPXUjTdNq7b+G/lRVWxTDwdmVhWn5pwo/q2rpaGoBhJbwYrk4/559
	 BSU15SHyrRU2OvwAMqZaC3ikSB50e3W6Si7xUZNSoIPdTqs6V000n6huRkx/+Qm1pamkh
	 eJIV99qNFNSuJeNghsMZ8HAj4J5N3YpWukbi02vekdA7S4N1WREcz1L9ScMwzDTK3XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JFOOkmcT0a6WL33rn6CQZjth5kSWXJ2rHdG3IzPHk9E=;
	b=e4Blp2jP+KI5MXL4EWy1xj8p1DuElE+dHO30Zaw9aRl3wvUY4cPpS9oFIIqkw7xCaBH9
	 0ep7Biha/32PTZs+SBjCHehruSaIeJRED2ut/tdlxtuA3+cUaUKmHfv3RNc6pmuaykgr8
	 b9BaibbSocZa7jYmmvGufjYvQg2jXdVhvs1V7L9/oFtSj1Qo13FF34VOkUE7i+cDLxBlJ
	 s7S4JSNF0ltNoyWC2HsWEZCL9ZPIoH3yMEs8ppP6/gIibu4ka5CpUyfD+NuEZNA1VoIQM
	 185KRnzoMI+5n1yJPNt19GsLZRN6g4Z58b7G0nRbNXCBfdLMu2AUU6QIW79lxkV65fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aaSpv6BW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AF7606A685
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 08:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AF7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aaSpv6BW
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56ac34384bso220771066b.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 00:40:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797583229; cv=none;
        d=google.com; s=arc-20260327;
        b=SoPjiYJe3GAkKBUqu3dR5ahJVDhbpPFyt9R69qyNQ9DVi/FTvDJ0D/foB5ZMXYEuZV
         CJ3wlzkpna5tnIPMiWJywk18R1cpq2uaPyFQt6I/YcyeIx/ecunl/zCEWUUzWkLlh0Gg
         bXkZD65ut+e4BmY1lL5mQc9IDlpDLgB7n1nwrx+7Uz4VZSvScH3IOcRfDawja+vZmPNq
         kJIpH3rhhysJC/UDfW/GN0bgCiFA19uJqkum00WJvW4rBQl8voCudhWZZ5KEBpoD/RRa
         mTNl7OMtikHcDrNrwyKLj/JRhwyNCRIHspc84TytMcMT2bypmaEvKLrhXH5+QSsbEIbU
         Cauw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JFOOkmcT0a6WL33rn6CQZjth5kSWXJ2rHdG3IzPHk9E=;
        fh=UuEIBvKRIq7mzKoTdrHfg8oBqEUwLmUXvEdzs9U2/e8=;
        b=RAgYevL1CVRU7FmuBUL9sD6zpc1fysAXquXk2E5ADnP9huj4Edn3cwhg7xiNEMeznL
         fW9elK63B+6ovtwGgyC6596vZWdBIgBFAyvSyGq382br0kc9GaZXIlH3j6VkFtSi3VZ7
         oFG/2CTYf8MB9gXczwFOVxAB5mcQNGPygOR2lmOC8uBZcz2CpD7X48ViY9vyYPdS+QUW
         aKZpmfOWrBR4FLstQgDMuxiovnyp0UxBCspNjKk5IjCMYzDPOzyCeRYOjCLEnu5EImAx
         8h6/VBan/zFcUt2RhiLPiW2V4FFTz5CdZ+TshLmd62lk0dp4SuZq78AgrLaEAD+/Fj7D
         CJzg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797583229; x=1798188029; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFOOkmcT0a6WL33rn6CQZjth5kSWXJ2rHdG3IzPHk9E=;
        b=aaSpv6BWcaWBkIWguNgJelXRcGvbU3XtPajZ9SE8gmFZojVgN6RHbi6cmV5pLpj8yj
         tavSswW0mMwiU+Utb8sanxfd/ArrDN8Id/UuSi8j6ra5cRwGAo3SNA1biUezXr/xsJRf
         W2afKBZ3xxlULmZUFCWm22GaUAnoLnphLgjIPclD+pdZd4c3On3so5l8KRZQZ5ytcRZB
         XKtXyJ2TeIcEYOWtzx8XNBFqdwN3lGmaXFFDu2G6XB+2ruE/3ADttpKODrB3O5j7N3o2
         q0g0T5acTIhozQrr18mSrxuWpax8vk0Yqs/yuNfK6zckw/IUcQux9reO9l4YNUzS6uzX
         oZ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583229; x=1798188029;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFOOkmcT0a6WL33rn6CQZjth5kSWXJ2rHdG3IzPHk9E=;
        b=vkhqzwkuiLGfbsEn8EZwE3Yf0a6r6xglLvXsMhGLoI5cgamRkcS9aIKfgiqShVzsb6
         ajFUZtFg+2X3lpMkDCy7ZmLjuIGfSJSGGwbycDQb3m0n7NDyVX2JTmY3Lv9y7GDmkZfU
         8xkS/MMHuclynDJsgCwrO4L2Fc7Cw1jcyiHLERBUzXyZw/YCN8jo/26onObd8TR4lMYz
         PkFBJvT7ERQdra3NojtudLVRfJ91GDq9YbXmP/Ks75sMUblkJ4L4TuU0K2x9pNaDtRfT
         bhfrqzaewajFHf5ydjwfRgVUO5tJX7omB04hNrl2AEcSQbHVUpFkFLz9esCu6GuqVjYG
         6P3w==
X-Gm-Message-State: AB4q+uE2i58s7lEWOpqJe3G6fP751YnKRzpg5xSbC4trSaWMgYzgDFpj
	9sUVngzoOAW7BUv50q68LPO3hEKaSF9PTcyHAwg/UcD1qIQaROht+kwywvd37DchMo45zBg7PL0
	ZjDefko/CWr6M/UjOvv0i2Zym9Y+7Isbp2SqM0hL9L9ZcMC6NInC/Vu5S+w==
X-Gm-Gg: AZFdTZdCygQIlrL4RgVZGw540wTkQgLabb2dWlHlJx1i9f2TWvKEPXyIVzHk1ak6jb3
	vyFuvx7o8A9HB+bn/F/6Oi+FllI1ldla5rZOBbS7NE1eNTHyJk2gj5ObudXxszNWSL3fe0FsUrq
	3nDdg+K1eARDujZGehU0242oPtdKmZoODTfRTS/RCK8LuCnOtvAjJeon1igIQ9Ev/cq656/J82t
	H7VzUkHR7zKImxqLgFjWW0FXBAIApQVU235Wvd5OFdv3XocKs6vT62Rbk3YUugMHktCbU7KkfI1
	e0Lnyp3GQrYWga2wXzGk6GB0UOUJ9EFBaQwWipgiLhdzWQkBBGERUdOOfheV1xNMo1ZACY/F+uQ
	PB+Da9WAnwHm/sBjnhe/9Z+mbw4JWUUUu8lD3e/EUHIFlBg48BCjeb9YayH+L5tdSMECDhFw9j5
	5ptcwammkuhVHRm+ItKCcgIkjKQkBm4Gn9HPJv2n2q
X-Received: by 2002:a17:907:728d:b0:c52:504c:bd7 with SMTP id
 a640c23a62f3a-c56a35bd975mr294756266b.26.1797583227834; Fri, 18 Dec 2026
 00:40:27 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218071942.3782604-1-chencai5@huaqin.corp-partner.google.com>
 <sashiko-outbox-276902@kernel.org> <CAKRJOonfWzshCfr3DyarYZtC5nw_aR=HPm8Se2a3=BktYysP0g@mail.gmail.com>
In-Reply-To: <CAKRJOonfWzshCfr3DyarYZtC5nw_aR=HPm8Se2a3=BktYysP0g@mail.gmail.com>
From: Cai Chen <chencai5@huaqin.corp-partner.google.com>
Date: Fri, 18 Dec 2026 16:40:16 +0800
X-Gm-Features: Aa3M54qot0JWXzG4M_ZvvYCCHtwt805L4ygjnuSG2zRgp_EwhKBamzTOj09F4-E
Message-ID: <CAKRJOonvoRUxH0fNMdOBmonSKHz6bvb-jGBWZxJwU=svZWUyZQ@mail.gmail.com>
Subject: Re: [PATCH] HID: core: Initialize hid->inputs in hid_allocate_device()
To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please drop this patch.  The HID ->reset callback it relies on
(and the i2c-hid -> mt_reset() call path) is ChromiumOS-only and is
not present in mainline, so there is no upstream path that triggers
this.  The fix will be carried in the ChromiumOS kernel tree instead.

Sorry for the noise.


Cai Chen <chencai5@huaqin.corp-partner.google.com> =E4=BA=8E2026=E5=B9=B412=
=E6=9C=8818=E6=97=A5=E5=91=A8=E4=BA=94 16:23=E5=86=99=E9=81=93=EF=BC=9A
>
> Please drop this patch.  The HID ->reset callback it relies on
> (and the i2c-hid -> mt_reset() call path) is ChromiumOS-only and is
> not present in mainline, so there is no upstream path that triggers
> this.  The fix will be carried in the ChromiumOS kernel tree instead.
>
> Sorry for the noise.
>
> <sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=
=91=A8=E4=BA=94 15:26=E5=86=99=E9=81=93=EF=BC=9A
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] HID: commit message and Fixes tag cite nonexistent upstream
>>   reset path
>> --
>>
>> commit 8a86a77605dfa997da4ed90821bbba3614641149
>> Author: Cai Chen <chencai5@huaqin.corp-partner.google.com>
>>
>> > HID: core: Initialize hid->inputs in hid_allocate_device()
>> >
>> > The hid->inputs list head is currently only initialized in
>> > hidinput_connect(), which runs from hid_hw_start().  However, a
>> > transport driver may call the HID driver's ->reset callback before
>> > that: i2c-hid treats a zero-length input report as a completed
>> > (device-initiated) reset and calls hid->driver->reset() from its
>> > interrupt thread at any time.
>> >
>> > If such an interrupt arrives while the driver's probe is still running
>> > (i.e. before hid_hw_start()), and the driver's ->reset callback walks
>> > hid->inputs (hid-multitouch does so through mt_release_contacts()), it
>> > dereferences the uninitialized list head and the kernel crashes:
>> >
>> >     pc : mt_release_contacts+0x5c/0xe4
>> >     lr : mt_reset+0x30/0x70
>> >     Call trace:
>> >      mt_release_contacts+0x5c/0xe4
>> >      mt_reset+0x30/0x70
>> >      i2c_hid_irq+0x15c/0x210
>> >
>> > This is observed on a Chromebook (MT8186 based) whose touchpad
>> > (093A:1806) raises such an interrupt during hid-multitouch probe.
>> >
>> > Initialize the list head at allocation time so that it is always valid=
.
>> > The existing initialization in hidinput_connect() is kept, and is
>> > harmless since the list is still empty at that point.
>> >
>> > Fixes: 47a9acc1e720 ("HID: add HID device reset callback")
>> > Cc: stable@vger.kernel.org
>> > Signed-off-by: Cai Chen <chencai5@huaqin.corp-partner.google.com>
>>
>> [Severity: Low]
>> Does this commit message describe an out-of-tree reset path rather than
>> mainline code?
>>
>> Commit 47a9acc1e720 ("HID: add HID device reset callback") does not exis=
t
>> in mainline.  In mainline, struct hid_driver has no reset callback,
>> i2c_hid_get_input() only clears I2C_HID_RESET_PENDING and wakes
>> ihid->wait on a zero-length report, and hid-multitouch has no mt_reset()=
.
>>
>> Also, sensor_hub_probe() in drivers/hid/hid-sensor-hub.c already calls
>> INIT_LIST_HEAD(&hdev->inputs), so hidinput_connect() is not the only
>> place that initializes it.
>>
>> Unless there is an upstream crash path, the commit message should be
>> rewritten for mainline and the Fixes: and Cc: stable@vger.kernel.org
>> tags should be dropped.
>>
>> --
>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071942.3=
782604-1-chencai5@huaqin.corp-partner.google.com?part=3D1
