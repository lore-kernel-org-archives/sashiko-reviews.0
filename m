Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798387867;
	b=Y9oqwTU/fNHycvxLyLIXdLLPTo/Bwl+Aun5QuA7cxzO8/2W/YiDTOvnr+jvn0xO2zA//
	 OSBisB2hbcikj10rAc1Fq8ubeFI5KzqmNLFAGPBY4rivLjtjccYOddb6A0HSECqI5VskG
	 MF+z+RXEenP9IyPifZfpOtwoEwwGC7exGf1cy+KwbhQVox4R3DKgvsaL7A8XhFi2pc87o
	 gTe0cbLFg6SnLThqYRszue3ohZ/JohhC9jMUvQdJjEhrBBXm2H3ruqI59vjxW2r4puLLl
	 LxxJ21Bw5xYdFwyKOEUiyosKwgeMl3joH7URNExRwX9Tv4W4L2hNgtwn7e26tHRkSeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387867;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
	b=k4YAeJmBqKgHyFpzofvtCnbt02Bs7jxU+R8DWnRoIwYdImo3JhZEab85SRNQnSgUh0TA
	 BtTLADZbA3lWvU4NBbiBzHe7CpS2yJIdOcHzbRd3Ulu+unThEOoH47C+3rdhCLk3IULYJ
	 QAdsWGcutS98dbLnHRYUvk4yJ9gd5UAMhavePIzAk9XeT6sIaPSqe9DsTmSixYqGvtY7D
	 UTEHGbnxM2gR3z6kGoau+cykRErQe0Jw8hWPqR2A/YICFhReiBRPUexoDf41H3GLE9WYn
	 ZijJCmjSEi+Od+IaakP6nxl/rL3qoEKXAPBb740svOcwj9kg3ZYSwE4i3B72p1SE4ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45178606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 16:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45178606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681e3bfaee2so4049010d50.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 08:11:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798387866; cv=none;
        d=google.com; s=arc-20260327;
        b=rFFuts82zDRstCzz2bDhtAhua5idad3BhvUCFaM2THV+MZBIePH7UKTdXWo04RRtJW
         pwampi/tBuBj9mEwU5YOw4Js3bXC414hTxwD2tUVswOFfSHi9aBeZ4l98+79iGI3FIlI
         mPHbTSFQzOErq2xQK70zaW+zQwyQ6ail+4axvdUONhkTRp9FuBMDjWZ7E5rsWvzcANbB
         FWcPwalRdSixqy+A9/80v7RnlZ5wSz2dTdCi/fojYE/h5drCMzczS7EfdxzckvCPW103
         w4eAeI0qVuCXTLc8l/26zQIZ+MovSNVjdrq0DcxGcOLlpVcWoI1T7fjBO2OT7ZUPt6Kr
         THKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
        fh=Je5kR1NTo06qX7nR1XixkCUPJHMVSJVWU42vj/FymPA=;
        b=ZgmQN1CrKd1LcYja3QTLmiotUFODkcx6uHMGiPoR5vBr453wpKq8Y0AdaJBubZnSg7
         HUAtF40WYi4YTUKqSr3yaqyPpoJNvPi037a46+ou/TG2Sx9n2u81DiM/jw9C6LR5kZb3
         6xf+aVzuFnp3fBb+KJt5GYd5gW2p152eHQmQuWdQjqS9IcSGrrAOx7O0+6MUH2IHMBzX
         BEuSwfuA/wK/8+MY9z/JEQALC2EzF0RgxtjNRvTuQNRWxkLUiu0M51zRzlxbNx6zlF9s
         x8MLQk3rgbWWwyBp9fUc7FdMLU1GGzbIeUD3Egdsn4CTLVz/FMsugFh2kfAqc+HQxvhE
         IX/g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387866; x=1798992666;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+KkOiOaXLGMy7AwfgBeeOxgvkOd+v0R1NC8SXbh6J0=;
        b=cluwV/Nd43m0tCqOs0mxroyyxNvFyXvNssxR/mUPHcJueSgPO7NqlpcpuhQQ6MK4rN
         JlmT0rY8VWHJNPDcJ37an0NL+zu27cfN7NdmfoIycupcmspM3xqCKEu1sjpJnCNMJOEZ
         4QDxruwGG6I5uzKT7Y0QmVOUHubBh3qBHHaltVUV2rTqHn8n6+LUQFaoRalpc36fITtv
         F7nz9vfaQAbbcVE0tJgvK+M4IDknhfNV2eTfZbRP7cIZS9m866rHWytsrlajwcAwcKTY
         c15PXbV2gqv8+z7RgSHsskK4O2mMXQ7d5BSwsi8IwSlKbffmnbLcZgPxbnUDUbY0OZA3
         +lGg==
X-Gm-Message-State: AB4q+uE+1wiplJ8v+21EJqARJwRxWDjkSEKyOvT+q4H0L2FA++1kOcqh
	EQNt1sGRcGhIsrzbZms2WhhBy/oRleVLPRRiAeArQsf8UieyGj7N1PR8hzfL3Rc31RT4GeiRc/P
	PFzplEWh66++SGhzSZ/bUtNRGyx0Femo0gQRC
X-Gm-Gg: AZFdTZe59q6qJ0uEpqS5zl6Ayv3bwpThWK+8qfIiizqSEgJfnxPt9SJBfJBCKFPqW34
	5lx3uZFB5C5gS36vtZba4c558AvZ8YC/igmuLrDNWl/JIOg7N9jDbW3r9X3477ZVffDHMEo+HX9
	9IQUI0HgkEaWeupc72eN+9mEaYCIaMF6GaD7keCuXEjWIFwz3fe12P42jPwC7+N9VExZ7zenUbQ
	p0AKKc7uUSx50Zm1+aIluyXnkhBKlu7GQn2ZNkmhfsQ+hjQavM4Ub6Vjk3X+BwUDJkHImSvNiqY
	LJLFAIHQYGFJguXE1b5sGld/WyE0pw6pTImkMlAEg5acOmVCn04/YJdXNack6+9Kj2VGV9EtFZM
	fXgKh5rYSulIxoHHGEl2ZQ0NydFa+b5/ARHrjBX2YaJyGMEZKxptueGOpnLjc7QnwX1RHcGxs90
	8EvIXzl+ud4f4LqyU7W3/m2m+svZsjM6J/loyahElv0JfJ7A==
X-Received: by 2002:a53:ee5b:0:b0:681:de00:849b with SMTP id
 956f58d0204a3-68208c1883amr4707742d50.34.1798387866237; Sun, 27 Dec 2026
 08:11:06 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v1-2-e8f250e11f17@danga.com> <sashiko-outbox-289654@kernel.org>
In-Reply-To: <sashiko-outbox-289654@kernel.org>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Sun, 27 Dec 2026 08:10:53 -0800
X-Gm-Features: Aa3M54pCb55-CZ-n0BcdxhKtqw42mRqiRu1Jw2MZNuJmeL-OfH8YV6a1zADRcHw
Message-ID: <CAKPOmqNPHzrbcEyZgcbA_0WYfO2xgawy1UMFWT4kDHBU7joYPg@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 7:38=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: rockchip: enables nonexistent HDMI on NanoPi R3S

Good bot. Indeed:
https://wiki.friendlyelec.com/wiki/index.php/File:R3S_compared_to_R3SLTS.jp=
g

I have the R3S-LTS.

I can send a different board dts file for that in v2.
