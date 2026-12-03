Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310612;
	b=Jr2Ny6jh6p+UEqBwe+MuDm6qP1LbFOm68POaPwD1zo56ctoKyQlnV4edUraVuEvEFXPj
	 uL6kSt1xx2B1xByCxgk1MM33T7EuM0nASDUENlkdL0A1CWe5HN+4Kami562VlniG6XsR5
	 ggQWHmYs4YbVcka79vS5x/Kde4OAGIw8nOICG2kgyI379pZHoPBreBoBcFVPBVIWhWFD1
	 HvlFzcuvTyKiQsfakakVBJFt9lVuDvokqRj+8ri7kWPksE68xDhGyMsL77vjfQTYM2Los
	 osbxlEOwzHuXfXuBRoo931iBWXPn0lBnXiL6+/zWFVaIgqpSjfCMshhd54vLN0wG+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
	b=0i44+k1C0RJzsdwd21wbmI7kyB4nQn+NHudqtMASv0hn0vMbuMeDSB6oqunlarCuupRE
	 /vVOW8BT/X3cIzpUfflvXVjswuHayVBcu7+6vH5c7QUKogakHfAInLjUUuiyPkNoDTpj8
	 UXFKXwyHxHp9dX2OgfDvgf2XVrbX4vLDvlzcQDXzKcYj7E/TF4fJ8iQFIHKH8H7VmSW6z
	 WVXGZQsQGkTbM9iaj2+to7nx1RbUlfRYW1yeEKWyIsEHHpKfM+2hJwAiH4hrGyG4yboFM
	 UPqB34o16DUjT5nriaSf+45EEMMPLIhuC/1vaA+jwATrgwi/5jwyMKSqK1U37afddyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hIJ3OGGE;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FAB606A334
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FAB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hIJ3OGGE
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4395d31228so2543550466b.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 07:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796310610; x=1796915410; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=hIJ3OGGECXoHo/cyRFMuQPp0pe5fzNhA+PTFQQI8DCiCADDQ2EEt8IR6TcMDUrwzh1
         EcQPnWHYfKX/qnyZ1QtaO7HPi5689y0NW5gxA+9H94xNIjzyBXDjAVipScgsPlfst+MQ
         OVmPDVwkKnOpqmB/CrHxELn1hPx3QWR0qnCGedMD3JR3oMHk6Fg5+hwGfk/MXGAviN1d
         T/WoFx4tMRzkm2clWEGfbtD8D5oDPYbT99JT0FHofH+h1AZp0646xbkIlzukSfQojERm
         tQJp8O1aCNqJ/jlk+cjebAiEBShpGvHJNqiyprHbQNZ9ABTpen/xcTBp7YDZkKvF7Ly6
         TLyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310610; x=1796915410;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=llRkxuRaDX/DdEtkCwUvX0+tAmfygQOVQT5u3AfbQUlOCDtk+drjQWxQpRGYpHYVW2
         nChWq+XYRLdf0w/zJmwYPanMMDwTqAUtazAy2DyOklXUDpou3aCi1N9/pmL/aeWjpu5g
         Bw0HCNRs3/hG0NZiT3n9hhWl7BIIwj6GiZnWPXYEZGaYJbdcCXLXyjphUKP9Sk3awuOD
         S9ZSUoOSS7h++voXgNg5HuJObSVT9mgt6B08emLqLhHgapotKIRIFAJbO70XRcDWcImV
         rcpY8lBYCbp+sUYTgi2hvPG1c4Xh/c9SpgblcfzHGOEubDECAm9L7N+ydRoPpZUWTk5a
         u37g==
X-Gm-Message-State: APuU4Z+NlwEms6lwE71tr0C583wVaaegoCgPBwfmOf3dzcKWftYirmzZ
	6teyrQwoxI6C1ocKg9l7NR0T91GnPDbh2Z8zMkD32qbty1NlQO4MkoUfp2VhPJZs7To=
X-Gm-Gg: AZFdTZfC64laN2B5i8Y0ddTpmnYuuJBjmP7SV/362fm5rKs5ysuDgF+mFGWrm1Ev0BJ
	eg5yDd5GRWNheGQeHRBWafbm+V8igdbzUPTIc8xr9PnSGDk6tVFU+C6Acconc82QyZs3g+WmdLu
	39Q/Hg0SLw0vfGxqFAorqPkXcN1Y99hRnpGQu8R+NVuFJpeyGroLEmrpqfZaz31Ue7LNXq0R2nF
	jJIgDGaBj6FxY1+yioGd1cTeMLH9tV1RQVl6CRLqE4Xz4yy0AaBkdO+drV+9qG6vUqmejB37LfS
	f+zotM9X/XiXBussSmh+7KMfEgui+iTX6xujgkRnd4kQXeZvGVzBbkjaTBW01Ew7IrumXBwAowC
	IpTf4VvHPtEhkkkPrFHTqeczKcapm7X2vpKYsF/5WPIG4jkafrVwfJRnNlLJW/VbnZunSloScZk
	GE1+JhUcEWBP+vb4NvGielFFS4S8yriUweAvDMagnSn9GgYEuBgdR5xUAKtJnSfgdVg94n7CcA5
	iWykI93iA5SLjy9/iNYb5pc+b9kT9jjl3b0k0MjPaudsYumwRRTX8zsWfKPP5dIKaJQDy5HXgst
	1G1j6kHoodp1++p0VGed9F6J3O29chZFjYm8zjzT3TbpfFXeUehPM7gj35TYFQGFSriYsA==
X-Received: by 2002:a17:906:115a:b0:c3e:ee86:d2c with SMTP id a640c23a62f3a-c513a866684mr3062993466b.27.1796310610250;
        Thu, 03 Dec 2026 07:10:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm839554466b.14.2026.12.03.07.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:10:09 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242942@kernel.org>
 <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
Date: Thu, 03 Dec 2026 16:10:08 +0100
Message-Id: <179631060852.3767986.14591587256472203348.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1631; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=axFR7zdkciRRa1Ocm0N02zwQSIR694+00B+fL7uNq3Q=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCbQFVf/4dCJHj/vRzx7crMXneUsyP0oPX6AhkVyy+c
 /J+UvG1jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwkK5CR4VnrX/3uuPSZwa7/
 N7gbeV6yLIx+UZ07qUlVKPb1Vc11HQz/gzbdN9v7802Ntk6nMEcXg+qkh49zViZFJW7jz7tXwr6
 LGQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-02 17:19:31+08:00, Jian Hu wrote:
> On 12/1/2026 5:16 PM, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] clk: meson: gxbb: accidental revert of gxbb_cts_encp_sel mux
> >    shift to 20
> > - [Medium] clk: meson: gxbb: missing zero-divisor flag on gxbb and gxl
> >    hdmi_prediv
> > --
> >
> > commit 3ea24038e4185d59261a086515637e35e0fcb1ea
> > Author: Jian Hu <jian.hu@amlogic.com>
> >
> > clk: meson: gxbb: Model the PLL pre-divider as a divider clock
> >
> > This commit models the GXBB and GXL PLL pre-dividers as separate divider
> > clocks parenting the DCOs and replaces the GP0 PLL parameter tables with
> > multiplier ranges.
> >
> > [ ... ]
> > [ ... ]
> > [Severity: Medium]
> > Should gxbb_hdmi_prediv and gxl_hdmi_prediv also set
> > CLK_DIVIDER_INVALID_ZERO?
> >
> > Previously, meson_clk_pll_recalc_rate() returned 0 when the pre-divider n
> > field read 0.  With only CLK_DIVIDER_ONE_BASED, if HHI_HDMI_PLL_CNTL[13:9]
> > is 0 at boot before the display driver initializes the HDMI PLL,
> > divider_recalc_rate() triggers a WARN() during clock registration and
> > returns the parent rate instead of 0 Hz.
> 
> Unlike G12A, the HDMI PLL on GXL and GXBB is pre-initialized by firmware.
> The divider register reads back as 1 rather than 0 at clock registration 
> time,
> so we do not need `CLK_DIVIDER_INVALID_ZERO` and no WARN will be triggered.
> 
> 
> I will add comment for hdmi_prediv in v3.

I think it is safer to follow sashiko advice on this

-- 
Jerome

