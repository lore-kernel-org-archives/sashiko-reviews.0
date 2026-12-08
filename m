Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714974;
	b=MudT4gCZIFQ2uu2cICXz0qNVnYdOXhKXRRLf4SswW4q62iiRq/LU764kATbO9gjAtvH6
	 bF5MOv346WNxaHIBN6+0GJnah1M81gz6n4u24j97olVUAMvYrbuiYnj+gGoJBH/y2CvtG
	 UNckONcgTnTY5uv9uNoNrBKTtBsnH0X1kbtZunrGn+93pXcHO4VKI7yx/sfeiUJkbLbG2
	 Bts8foZase6DjeRObDie9edI+EHTRxP1IwTSisHqP4nI1TX3pHubI+WXFKAu/SGKTBJKI
	 jI3pDfcJsEugXgS0rlbcB67EpOJg+AFmx6JStr09xfRBTdmjPmLbR5s4iJGiwbzWZIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
	b=SyLLcSl1jD1oDE516mOoEWQbhWE1wHsyEnFM5Wj9evlqUQe8/HcCv90aVggV+gcBvkfQ
	 8dYjuA/muuBbpN9IWKvAtkyRtRWoEiXdBJCuUgaUGzuAEC6nLzvaeU0Xn9bWktFhBd1k6
	 k4NM5+iVBeO5d1IopGKQGrJ6SVf9ld/PUiY4lbF5bD58JkITv+yg8oGi1+guCfUjL5l0I
	 vunSMNpJ01vU7776QGfHHjDkbHSccqMf2yCalNFjOVp9BeoIZtqYrSZN+9OBmbDyQ4GAV
	 Uhl/OZT+NxN+TTZh8j7JrWp/zYhiIsHZXTOmA3NVnOtBbVD0Wp/uqf9Xsps+cGGyZSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+SQctos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D727606A333
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 07:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D727606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+SQctos
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961b68685so376372285a.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 23:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714972; cv=none;
        d=google.com; s=arc-20260327;
        b=bthh7IgyngjRjDUW61Q0CQItp9ZhPlT3N1akyuA1G4UbHSkcs8n+WnkczmRRgI/MtL
         GfVd7VS4NHp3Zfog4RWjYwNw5kLh84gxR6fHx7QFcIiHbtlkSKNwUc5PZLZ1lXLWP0R6
         7TPWMTxhgcf2QaXyWnh2I3HxfpA+m5ET+PTbN00nRjTku2R6vWbivBy9PnTVzG2Cypz3
         L+hheQAuyY2O7Yb83vyF1jpLQtmBTQYG9s79K8h/YUv5KFAwrNij3jTLPtGN3CM5Z+RY
         siS84UjGphsYcsaMKM22Kh6adanyhPz9ZNxO2tzHMQeL33q0IRDdbQx5tWIUMd9xvwY9
         8EDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        fh=vEb4LIpeDDdfOrDtSoSHxveJg4SOnv3S7cJaAzTgWac=;
        b=RypDeIX6pHFVX84gX4CDkAXsgp+rjVyoCT4yzDm014l5OhkInnOVbzTb52ODDaCYq6
         LnXDXajLbijHN5Ao9qlLUxKPe2cI5PpGeQsZ+ivqk2dRzVrx6GvyhKxOe6JTV9AFu9Zq
         kfTFsguY5q0WvfumdLDJMd4tuGS78aehxhFThf97OMBBtzJdHxZtjHVS5ZbNyy4v2QO3
         E7sFGZEk2d8QLOld3hxZb5F6XUghke400XQqOO1r0ckM9wSukcYVng9z8wcvNpcAtHwb
         GZ+wt2QSPubUFSiPJaACKWKK+2lQcK1RtM37DkHhKiRGeYQr9Sa5jm0pkiqvbau3gCqa
         kzsQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714972; x=1797319772; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=A+SQctos3WrVyzN5s5SHEt4XOiD4Dicyxn2EhpfPi8d+iHwvUhLzLoiJw2UrPpOvGU
         S5Vlrvl0kmAvSbEB5Ah98usY9j/Nqv4DXBs7gB/8OxvoIXxnlD8dVW+qEReZE4Szrz+e
         FFVXedZ1rLbqv5+dd99O6vuQkWUhuQVVdAFTG3kpaPoJzZIHZUmiqjCIYhe2SZs24qdi
         DEtNiXTARMBOHhYDDzh0e4eEUsvhh6Jwhgg5AlQEXt7GNNcicOwpB/D1/V8uWAxXfrWg
         wNJhI6IOYyFdwntc1rufeO594OtPEqcEZGBv7cUgMjjz4JjdVBcC4rdgxTboJoGcq6Xr
         JcBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714972; x=1797319772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=OaKPNN0NyfF7nI0Y861E/ajZZvK699RIwcSLxaPKpaQNg+9lbaBMxDsr/frs6Fl6dt
         +lnXdMBz4koO6Sp02g5qh74oKafkrznnr0rXyPRvOByTpUlgQD7uJjkejEMzt7KLGhIb
         oK0je0bzg0tlmK1G274q7G55dl2TOLNIZjWxJvY4cmG42VjrqXUe8wUNMPCOravB8jLg
         Fc0n2DLdmAzNi0VPkWP/q0mYSlCSGomZjD183DyaFinVTQGRiZMILwfj1QTFDaVBr2Ve
         95M9syfdsFD3wVcuQUG+MXYNxcHLm1RZOzX68o6hl+YqKzrHN6ymT0NK5VoyTueu1fTk
         +1+w==
X-Gm-Message-State: APuU4Z+Jkxr9fLycLVIEqOaJKqN/vqPZJdXlB8g5ipZXvlYOKLNq7bkL
	C6gNYRSsbx09r3ATjBOkC+DV9HpGVdvJ+J32SM5kCjooiJ8lGyYPeHureoNaz4S/gUS8v0w/Nd9
	SY+d2cl9ctPgP08IG6A6yZ9pRiTkTCpIx2fYU
X-Gm-Gg: AZFdTZeutGi47iGXH44JISjQK1Jnhso0/kTH0jeUkaWRZpu10id1eM2Ppu5CIF6UpV8
	x8u4OFb16UKmpJDHk60Umoo+L8v/gf8md3TW74H9i/bZ8Ofe48G9sXphbcZ+aJMoCmKmAjE0CGU
	DRkhxAaCqy7O5OocfpMcSZvlWl8K1Q3LFXZsR8W8VhEWqtOQ9WmE9q88jFriT4iEtLr3i0RJiK3
	3f1VJunLhlG3UrMxaTjv0zAg0Sx1l/k/TnpWirTmUapDRgF4i/DYrY3AndRdd8a295qiZqK6Npg
	bLyMnHG0Rt0qn0kRHE28f67RAuFP+BuGox2pjQln1Q06cjHs18Z6o9aseiRhj5xdZdpLINWX24O
	Mb9sZeuDpkKzJ4cQufgDnpIbBKgmIKvr+TtXpxRHCH43JJIprxbw/iaB9/KSFAhrpLsO3qHU=
X-Received: by 2002:a05:622a:486:b0:55d:31e1:fe1c with SMTP id
 d75a77b69052e-55e38d7fc10mr188707531cf.63.1796714972540; Mon, 07 Dec 2026
 23:29:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com> <sashiko-outbox-255013@kernel.org>
In-Reply-To: <sashiko-outbox-255013@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:29:21 +0000
X-Gm-Features: Aa3M54qJCB2Rjt_g-Wl9RjmgyH-nQHvZ2UudgkRAwD4MRStlj04ovPK4wtH72mY
Message-ID: <CADT+UeDSNM4mrfS0HcxGhXHsHz9jojhy1RPVJHVb=Ssn76Z9vg@mail.gmail.com>
Subject: Re: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:27=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: renesas: enabled sci1 console has no binding or
>   driver match


see [1],  you already reviewed the patch.
[1] https://lore.kernel.org/all/CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=3DttLaaM=
2+gPD2d-jw@mail.gmail.com/

Cheers,
Biju
