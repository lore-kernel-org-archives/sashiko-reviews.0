Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798670203;
	b=BS/mSziatC/5FTWD07EoRBW9Z1lcUI+ZCEOi1w8+NC+dMjTc9hztq7Q9ozN5VuxTjziZ
	 FSKZNntckweza4cqyfXc/DsmAPbv7pmY9/HuWc4kbZY3JLniCrPUglfC60NBoNrTPFNIQ
	 kC7PEuillLaezHf666+rqsoAKo0hNbLL9VzheJVt4lg76t8z5f1TU+KlD8c6wwd+TOySM
	 7xnQYSAiWaYKXlYwyO8dFPzIQowVynw8+pR695HARynQeZ+1HKj6quHO9e50YRPPl4tJz
	 ppHQFfmisJsJf4eoHc9qtwjRSrPH1MeqeZCcb4N1+5+zQ8INzBGlbUtfLWYG2nIGUPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670203;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
	b=i8YclVCkCDbPhjT9zjpv2N7Wq9Xu82KTvTex85pHxSuMGpXwifRJxaI0WjmPnsKFruUx
	 FY+A/6MqlsHMmbzcWrC2Cahoyk0IRNm6nSW4Xr+jcLKD+sWivWkVlYvgDscbY7nBQvceu
	 XLkzi7nX8j+AW5lhzV0sFL6elI7Iq7aiVwOClL3z8YGKIIfT+mGBnvovsqeQhZUuEpvWl
	 Vi6HUCgbfHcBTjY/VLQO+colHk+eUPqGjmhuXEZ1hzO4wPqE9m+NZXpS9Rmp5gxBrc9F5
	 q+8xbYutQd8Tii2LsRx3sMkhHlA4S7PMF3aeo8rPRx3xUTXHgIEd/ezdFgO5NCBjl+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B2B606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 22:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-683842e70adso845774d50.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 14:36:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798670201; cv=none;
        d=google.com; s=arc-20260327;
        b=C/hV7lI3seTWSPQOatBKxMJkmjd/dGK/h4xjluuuAlJ3oxyQzszdzmzETJh9nmVStI
         lU1YwwVjcxPXTKMMkAXXg8nx7CYMp7lQ7QcbEAl7IaNXw6iNzM2qtrOqPigvpzbuzF68
         M07ANiJZtfATRWCf54CwMVRfJfvX9/cDnpnI0e57qhuHAG+tVwKfNHsrW3UcSAT0uXaq
         2wDot25TkXZ+7LTnSSzLGIzCunqHh6bfY0emTDNMlXHHTgvtloHkYNHLywzGdT+hgsP4
         oNBEYNu/R33iCMOpti7pP5cZ4uLAAu/kLQ2wHE5GGRoI5kk4UBvjcyBJJ32ILNQSRZfL
         5weQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
        fh=Je5kR1NTo06qX7nR1XixkCUPJHMVSJVWU42vj/FymPA=;
        b=B9niOR/6grjprwHvPmflFDfxFWSwskYB8PSso+qdn0EOQxhmQG2HhXS5ShLVm0LYdU
         AM6cCJ76jWLAj/drHfHe9ygXB8iwyX237Iu6yXuFU0ua1A6kigq+O26YUjP+1I5ZaWeK
         zanrLsoZdOMv2LSXFY/uXNWRTjngssZiOTHXGIyfrBgDEUunOsd0VuzRPaaWF0jriudM
         GNbHYmq69qC/cytF0iW1YNxFotsMxf6wqf7l14yFMb0YJg6P2KnHzDrLN0rvnoIJ6b8O
         o07W51BX0fgTFPKW0jRbGCopTKQuWZSZJnta0COUiQYwzZ4EnNdHV1mLrWzOUfHGsuIA
         4HCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670201; x=1799275001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jE6HV3oozC/+oUPj5N7YIuD7mUUpBPNjgG6HAywxvJc=;
        b=nyeyOTdlQl2ZddWb4/9MTMUw8//7Q5yZMoDFq64VeGAVmXFlib931MmGrWcYRYjB+I
         kPlafpEwydg0srm35VsXmegEHEZrmykVEIpYphE1OzjxbOBKEHSsKr2dOVEz337fYCZy
         oRXaRhcgEN6oLq6dpRMhEkmBI4h3rKvCUl1t7V6YPmZpsZ21zBzh3BhXBiAW96uZH9O4
         LQ1IKBCjs110BXRpDWVLLDCkpASxaNOTTJFrimSZebMQ3FHSM8aJ1x1qPsUD7nxLaoQw
         eHKemDKIFfEseAWUj0qfztWZv7nPQcpOl7pHlSvfMi9quoiNNQL1yOoYgJexow1fWh4I
         FTCA==
X-Gm-Message-State: AB4q+uGgWWeXu2SZZv2ogSPUk9o9PlHNnxmtIibycSO1fa8HEnaVxS25
	HIJ2QGAuUmH+qx5nensq1JzsvUcwwL8py8uN68fc7SZHFasSA4njd40r3N6j2gDkfPgw3n5g0Z4
	diqaU0PK0sRWKSShHiGLIjMTTDzZmFCbMow==
X-Gm-Gg: AZFdTZdMZcQJA8fSmJdvQkFcS5S5EcWgi3xbPrqpRZu5XxB6pfrm8T6uQBu2QTtmSL2
	N0ssYEEYeP/LrQmNc2MKxuA7zu1A2XMav/R/0cO6fqEpISXSKXr0yNWgoPKeFICXOtuu6xYenfl
	ETwtYUcOrMQShorXppYaQ6t1i8G4lI+pXABkBEY+i+SFMSBFKRzLH6cZ47rX7FDTSzHATVrmWWg
	j3jeerOeMoik/pvOqLQyJB+MKCNz1IZoCdRSTJXSF+MCAH0duk/8LuMKqngNT/bE0jIPYPSYPuc
	ClMF7Sd+wh2l+7QW2y19fcbxmW2GfC3Fb/ZvjeneK3OMoWcGtL5K2mO4Ut0AauTY6axzH43Absy
	OOmSWIAnLtzaVzHGoYyILRCa4TQyDIm1nNVxI+J8uEqUSJ6/cPrVRsKUgnTUeo+hvJW8NX8KFkV
	dKGHaWj4MuyQFk9HT/P+dySgjLsRXjn0Zyo1illkv6NVxqeA==
X-Received: by 2002:a05:690e:4411:b0:67c:1e37:2a8a with SMTP id
 956f58d0204a3-6820eb7e213mr5449200d50.41.1798670201557; Wed, 30 Dec 2026
 14:36:41 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
 <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com> <sashiko-outbox-293063@kernel.org>
In-Reply-To: <sashiko-outbox-293063@kernel.org>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Wed, 30 Dec 2026 14:36:30 -0800
X-Gm-Features: Aa3M54p648qsSLTyKJhS5lvqScD_kne1JYTNgdeXW_q2md_ExpV0C0g3RWL-23A
Message-ID: <CAKPOmqNea1V0y+ZeKArxK7moRJ9aHb7e9vNzOBn13qyVAbLirg@mail.gmail.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:25=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: display: vop2: missing upper bound on endpoint reg
> --
>
> commit 26a315a6ca99c8ee4441526c9c70b36a3805a1f9
> Author: Brad Fitzpatrick <brad@danga.com>
>
> dt-bindings: display: vop2: require the output interface id in port endpo=
ints
>
> This patch adds an endpoint subschema under VOP2 video ports requiring a =
reg
> property with a minimum value of 1 to match the ROCKCHIP_VOP2_EP_* output
> interface IDs.
>
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..0ad3a7ba79425 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,19 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              The reg value is the VOP2 output interface id, one of th=
e
> > +              ROCKCHIP_VOP2_EP_* defines from
> > +              dt-bindings/soc/rockchip,vop2.h.
> > +            properties:
> > +              reg:
> > +                minimum: 1
> > +            required:
> > +              - reg
>
> [Severity: Low]
> Should reg also have an upper bound such as maximum: 11?
>
> include/dt-bindings/soc/rockchip,vop2.h only defines interface IDs 1 thro=
ugh
> 11.  Without a maximum (or per-SoC constraints in allOf), an out-of-range
> endpoint reg still passes dtbs_check and hits the default branch in
> rk3568_set_intf_mux(), leaving the interface mux unprogrammed at runtime.

I answered this question already on a previous patchset version.

It'd be nice if the bot remembered context.

(I tried it but it wasn't worth the maintenance cost. Protecting
against zero is the best bang for the maintenance buck.)
