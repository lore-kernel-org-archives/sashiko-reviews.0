Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420518;
	b=zn/zFIBQVSkrsT+5MNbowi9UbUcHkEdtsMYHzNSMd/53sV2l2Zdlm/A/a19048fMDjZJ
	 jL28J1PYuiYqiNjsY0yc9T2ngvKtrTwpTbBzUDSeBd8feq6ZKhRrTfdNB8QcjbLK/zcsR
	 1oF1o6j56/XIZs0s2xPQUgOVAP9KzhW0jUco84Su0/Qh58UqMHVDoEFPz6cIpP2HEBywe
	 y2mO1oco2P8Q0ayGDOpaqIvo56VDn+mhBQZqBEuQ6WFosydUOQmLd+cbxTiWj88a9dMY+
	 oq5BttdbdXvdaTPN+cla0Zj9tWaOaAwCEV/JFDvSC10/LMUI/EqFT0uDGCIZOmcYJQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420518;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=D/b657wCCzVU6eMHuXWkTq8kMluD3JQ0XM09S4fHcjA=;
	b=shhm4feD3LQBHG6Btg31tTrL+4pqFX/95rl97d3PL11l4NTWxo5KldnSbvJI7oZDe+4H
	 bcwzTphW1UU05RczmLu1rYpv3OZyEzoEQwG0rbbS0Ue1h3E7YfH4nk7pokdACgz29uyG4
	 uSFRkCNPjus855g4R9rHZstjjpJH7EWtv4+hLzkJ4JU7S7F6LU2YDlM437ehrGO3qMsGS
	 IwqFN14CU24fXXYmyyub0EBnB3sNRFNB3ov/xCsXJBZp4UBcAvdVwLdxaDwTxGtUCnWEK
	 yLYx6dcPcloiu99htXJ9OGX+ya409j1ezcSIOM7qLJmqa1t6DGNHJWAjBqwyGdk+1ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW0ICoXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F09A606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 21:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW0ICoXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8AE1F00936
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 21:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420518;
	bh=D/b657wCCzVU6eMHuXWkTq8kMluD3JQ0XM09S4fHcjA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IW0ICoXkkOyCgNegD3rS7+TxztS4MQTYOQzzk9wuOF0L49POhRVWgUmz/vQICfKcx
	 udSa6STsrSuNGPU6kruk2uLM5ROPD4f0S7BsLP7vVd1qWAOkxelsfKkovseSftjr6g
	 FIk/78JeR9xbCqLMJKK/gqY3QSRTZOm4Xy5J4egpJGmKbB7luGoyPXqbgDESLjQxBf
	 uiPjwsAC+090rM07z3DwDZedY43r/8Otzuxw+O5LGP0WLfqzSugqGUPdA341l/C8B/
	 wjf38AYQwG4MwhwFXFuQUqOEHqtnQ/OJtlvVnqSDjJQkp79p/8bv5zlYU+9bm1pBIW
	 d1B+9aJbsrSvA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1479a959aso1185826e87.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 13:41:58 -0800 (PST)
X-Gm-Message-State: APuU4Z8veAQJL72jNhi3+fN/gvMV/cERqPj77G7PBHCXL09VBG6tOYev
	L02RV6rmsHsJb1GwMUV6DJsx7nWqABJjzj/5W2+192Mn21JY6ogKMyAIdSwODJmxold2Tb3Jc+v
	AcaZ3hsYemECvLvlBqWKG0aXfTfwcyuw=
X-Received: by 2002:a05:6512:1585:b0:5bf:d353:27ee with SMTP id
 2adb3069b0e04-5c3861a2618mr823381e87.59.1796420517067; Fri, 04 Dec 2026
 13:41:57 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
 <20261204-ux500-dts-after-powerdomains-v2-20-989e676de581@kernel.org> <sashiko-outbox-250239@kernel.org>
In-Reply-To: <sashiko-outbox-250239@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 22:41:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLmUtGQNz=b6dydPvBvEqOGgziYfoM1c=Fj_dVVMTZNwvg@mail.gmail.com>
X-Gm-Features: Aa3M54phWgq1b1VcK6MobDF73IILRSqdNAPM8oHQrx_LiMN2wBWEM3YLNnIWgNU
Message-ID: <CAD++jLmUtGQNz=b6dydPvBvEqOGgziYfoM1c=Fj_dVVMTZNwvg@mail.gmail.com>
Subject: Re: [PATCH v2 20/20] ARM: dts: ux500: Connect the AB8500 ULP PLL supply
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 5:52=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> - [Medium] ARM: dts: ux500: undocumented vintcore-supply breaks ab8500
>   dtbs_check

Nope. This is because you look at Torvalds tree instead of linux-next.

Yours,
Linus Walleij
