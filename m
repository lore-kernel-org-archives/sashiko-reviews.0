Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798740425;
	b=NJyRPOoa4FCT79ToUKDTVmp9ioZKi148q9BHlRD+eV82nSPbgs7UCN2biKqDnqrqhM8+
	 MOH4uPYj4LEY1Vth/evDjI/6n8hR9uIpdi49V5F/SI4zLzEe3bivert3X9OJT4pK56vHY
	 yn+UCJ0hjmq8g5IXhAMhGgjmm40Mmx0U3HIjvJ2xyhjn1Z/PxroxChVIa9e9qrJgkF/cj
	 Sz9rsGKvE7jOmHVPI4pzedgziZMeg74qBd0Degz9LfCp4l+EIPzukkZP+3IETpRwQO8tt
	 R6T8US4vCx0pHjbn6fwWoBheQh8SNO/5kN6YRY+zQvEUmHtoEAAEAZR+kFwiWtRIBXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
	b=TwrbijSGeOJ0gqMpLRs8JMdPj97s0AnnQD3NUwTw/bGKIgwOC5LH4GU1jRzch4S2nD68
	 76fCJArD5sYpH50mWdBzpVCoQu+RnPF3pVnxxmkuiABJudasPTHz7pF5PX2iMbBQsJ5qk
	 qjATBaOxyixNxyYfk5Et5dqS6YEUpoNxhXAmwt9Yo60nUJ7AmA6Xtl9+BwtFC/ef+cqc2
	 WltmDlw92QuVxzO25DAcRYVMS+JNG5vcKEKGkb8/cnBu7E6gvpxA2eebXGbA1dgpwBbfP
	 Tedj/E+I64kcZveADHQDIua2cUUhrgnNDyqX58OrJP81+0j6lyt6wAxqc/ZimmdJXOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdLmsuQd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E3C606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 18:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E3C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdLmsuQd
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566cf8359cso1273253766b.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 10:07:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798740423; cv=none;
        d=google.com; s=arc-20260327;
        b=hwJ8BVAVjyhY8hOw/6/8+JcDjSo54qslmnahbscmH4HJV9o4w+EtyS7OHR/UfxboKg
         TYI2p+qTmn1y+SPgofzItMoGrJ0vobK+8zOut9rBgdxK5gx/6SoHRcvO+5risTDTO0IB
         3Kk/8iR5Vcl+OcdCI6DwuFz4dHnJr3Exc+bObdt0JQB/CahAL0S9VDo2oXfxhn27NP30
         9GEClFB7i3aQ6MwKsurlUooaYH9k7PyZvj0SWLIHs3MFTVeXjaD/WEeL7zlnexoblsoy
         M70Fid2C8z4LiVeUb4oNXO+zaFr6rPtBUzwVQUTLXSYUsNz/n7DcbA3bugcZzVifnzPT
         MPKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
        fh=r67KzIHHasoEniiHmNiHDjThdHYKyx9MCglQ69xKo2k=;
        b=ClKZT1yWWH9tq3tgz+k2XqVOl1attUxFMYrv71ytKU65S+ZL0j7RuB52jSh7ChNyi0
         sEx8UZvChirX+DQJykKYpSsW/NohsJZtehSqyZE6BraKejSfOdWr9iKRL5H3lIpjWgzX
         +8hRKWg7rtXsDz/Vl+9prpOcW3TKYeM9anLIRUbvq5kgNQe0RWEG8B29qmjskN/Nvo6O
         RlVPTMLkByI4uoSW+KPkEvN6uMcpd5+tag6hzSkSWHIFnzrejJClFEcyfgvub4X02fgz
         PNrCganAt8ia6c/PffeZxxVrz5PSXZfFqOICCJshV+DM/Uc/vziuA9iDd2sh4tyjnbT/
         pF2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798740423; x=1799345223; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
        b=DdLmsuQd8zNEv3Kfmo+WkY4spZafJtDHbOfpHmAvMBMMrjrm1cRYxoqEVD/+chrm71
         YvEEWqT82lnqG0+lx/oI3YDmIFXPxjBpns6zp7dY9s8eoHI1Zm9do+zbaMbvPe6cT6y5
         Mlvxun3X2qB9kvJFiCrlvEfUSVQYg6eFpth+oqLq/q3oWIjuA40R063HSt3SmnDzcrO2
         U+vO0CleUcIMeP5qMJBLTvdA0i5kGdHb5YmUkcFj0znUErVJy/VVSczdPfa2FfwJDkng
         UKuknjuZueN4YNVWygPYpA9/zCa5Gl9QW9nVLDp64tndIoUtr8rHWRsEtP7Mc9yksj2i
         bgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740423; x=1799345223;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
        b=XmiUppCn2WWT5WCWKDMKHC/YF44Dgh9jKjq6U1o5noK477RyS4QCRI6Zmm7qGa6ESD
         X4qawCAIcBNwjc6CBDwwqnTQk+zlzemISkTQaBlZ7cO9ojW7VIsSOqv4Ha1lLO2EAOUF
         8miUBjaMQg5hg8c2+iZ2l4tCQN8CA+5byH/wBROfjUSEbkX8XhMqLbWSraeK9lru5mQ0
         w2om/UCLCaO3lJfzKnUJ1xOEk0Uv/x//idvau9NppaQYYmWykqiR3vGU3cGmo1UHHIXX
         V1GbLWMcS87rd3cmBSkalmWXfOWU5m+HnID8mzYL9feM8Eb9HWRp87adMb+DdGNu9ZDT
         hvHQ==
X-Forwarded-Encrypted: i=1; AL+hErHDxvbRZq7paR5xp/9YAUiKPIY1yCdIjXftiXCoHmEMf1HG98vnUSZmqY8/6TMGgeM8pnbWDeFDXmk7iIRJWWQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGBTyOH+zcEZMxx4ytAoXHejWKBej0G+4mPWZEZk0Qk7AWKwuO2
	SkaU9pBNRGO4Mtwu+V3T5Qw/ZIbn3IITs76ohPkQQNMaQ1fNEVsCKynN0xBnOQcGOMetGPnw+eZ
	k3hKxepAk3zQqzShcQOF7oThY6iL/zLc=
X-Gm-Gg: AZFdTZdwATrlCXFK3jsdpVpYAGwgbnhMr/2cAWoypRTNVMQgs6Yc+KqjTe86SNY7Pda
	SZyPA0E4H335wGqeFSKwW04QxlTTuzNaVWAyPWAtBmvttfGp9PH6+S76X56apjdBJ5Qr2ZEQNPj
	kvYJus+KBPbqFWlgqtocjLCwY+nbaHMBXkd8/ZxCcvp+DE1wuasDjAy00zP1LQe9qEcOiAfRuHE
	lFbf2OY1fhs088dPUv4cAhlOts7j0BKuQGfOM2++ErLq3BI0/1MbqYCevuB1dC764YLu2i6+iKQ
	wR1bVyGDXlA3EeXSE8dm8TnWjivjOENUASbBYKIIAB+h0fskp8n4Yws8HpuMNqMVtLQ4C525L2C
	VjFUrLmrrBYVitKRtxMG7bl1mo0dt6LRwab802YV8+N/R5QteZZchGkbvNoGyeCu4m3WwLx/2Vb
	hU/DnaR0jIo+0iAGPR2//pm6T0Z+0M6to98thtT5Kpbs0E10z6h1uBtBwL23/LOky3w8X5mbJD1
	DAGnXQqVrzZcDDNhGqxYvdLmCuctHGya+demKzMMTchzph/SuW9lEJydUQ=
X-Received: by 2002:a17:907:c8c8:b0:c56:4081:c7e7 with SMTP id
 a640c23a62f3a-c59ea7f8d3bmr1637320266b.21.1798740423105; Thu, 31 Dec 2026
 10:07:03 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231170206.3133-1-julien.barbot@gmail.com> <sashiko-outbox-294107@kernel.org>
In-Reply-To: <sashiko-outbox-294107@kernel.org>
From: Julien Barbot <julien.barbot@gmail.com>
Date: Thu, 31 Dec 2026 19:06:37 +0100
X-Gm-Features: Aa3M54o1VdKjSXerNVh9le3s5npzlN27Dgwi6wOHnzFsV2Tp6A3TdgFajQNwHR0
Message-ID: <CAMGdRhH8e9T6JyFEGYOtopsn59fmEcYtVWEaWoqeLuzmFmwONg@mail.gmail.com>
Subject: Re: [PATCH] Input: xpad - add support for SCUF Valor Wired Controller
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> Should 0x1b1c:0x3a35 also get USB_QUIRK_RESET_RESUME so it recovers across
> suspend/resume?

Do you prefer to have it in the usb driver or in xpad ?
I would prefer in xpad. It would be a new flag for this specific
controller (or other controllers with the same problems), that adds
USB_QUIRK_RESET_RESUME, to the quirks field.

Tell me what you prefer.

Thanks,

-- 
Julien Barbot
