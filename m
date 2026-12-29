Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798505340;
	b=sJZmubxulXTIubSd3ZeDeal2rU10cZPFQC00MxFbhF+2ameKboYyFWdgISyzp6Hpdzvi
	 vzSMXZu9qNCh4FSgiYck7/72y+JMkf+PXYa4SJgvoUszd5DZYpkzEZIzNuQTk9HVpE4o1
	 zUf399iYyJFkm5rlkZxhjeu0pZ22AaIkGfa9X3y0kcOPmzex1nRoAHD/o/z1ZM7PpMiKm
	 ttZa5Nuh8a1v8hJac/DDZ0jzH8w4xxh/RcCAFxEUJ1Fk2EmNm/g5A9sqZ6U8ZCiMPXF8I
	 RR2tyno6Va7EkoAIGnMfIkK58Sdb4sSNJhE29K2KWBibAyv/dk9ZpjBS2QFhiAgoziw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505340;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
	b=pJz9ws4Pti6HhPT3Yp8d+oz20lkNot9zgEXZ5o0mlaShupCzZGC5JAs9uvA+T9vzIArZ
	 DGquXpArjIGS5YszaJqDYWoaZAn/MRKMcYeWMsB2uZJiy9k47LD6weFlvGZJRQUXKcH/2
	 P3cVkQJdp/+oCeMMvkFm9qReF9XAIc9DO+Rqf19SySDCDDTT7yL4xX+v9xLRxfNC/fpsM
	 O3H60+57i4jgCqd+lHote6MLn9r1zG4frdApcjr6fMPq53G7Y850EUXfXPW84ra5O7yGV
	 zUOkOs8q9XGHs8OkdGqUpZSwEIKapz+ymLjyxeSK9PVV9+sXUt6/D3qSIDuJAd9mHTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA12606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 00:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68254272790so1673915d50.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 16:48:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798505338; cv=none;
        d=google.com; s=arc-20260327;
        b=ojHoYC7WB92JcbP9wGn2PRyq3t1whlQoIeJC2YYrUjhVZAdAjlc519jx9Irlq2jaK1
         y4DMQv/vjpfiG64NMOBSUXfQbYN6/x8CgO2kKGkr4o2zcGjUxvPi2bqKkQ15X//wAhgo
         4HjjYpTpOWn1GEy3Eg3Vz1Hd3eNclclI6tgzJ6zodmiJec52YI71nIMYVf5FY3E2GnEX
         jDNcipyahZr2e6d8VrgXW3k6G+LU7Bu/p0NHc7nZmvznBDKy4zef+Ohp+0o/QczB3rX8
         P5XHMSweMUz6j7OuPBPw8vAm1wrvGOIuMj0+4N1VUT5+lSGgHV1ob61SWN8bzcmPloN5
         EPrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
        fh=Je5kR1NTo06qX7nR1XixkCUPJHMVSJVWU42vj/FymPA=;
        b=QyFCKBItirqK6siXyu/VbN6pezxIJmFxfoTK/l+g+v0vF9zEDjoaRVMYngW/kBWPvj
         ZHLwQvpZLqigF1P2/Qrct9iK9fdfwRySyqXgzwovLJ/r0rnNe20DQS98PxNJGFKDnuxt
         7Tjgq5T9J/f7h2rrGJsnDCtWodKE0Xyf8hVuKKYOWKj6WHN5di/i3RlqVZFvV3dt4joj
         YVKiLO/twA8ua14PwxNZ8OQts7+ICFc1DZ32IJo0saTaGYzY5mQkB26rE41Sf3QXAhSS
         4+CsMGqPF7Y4AqtfGmPzxLDZW3ZMbUs9aYB4j/d5BcF3Y6XCUOSS2rCtPUtkZBmA0PHP
         WYjw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505338; x=1799110138;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
        b=UFm1PrC/M+oHCTb7sH3kYLJ42pJdR5usqJmWnGXvkww3qbBqHz7XmdyKtcdya9NYEr
         AZNHLwPbzNo9khQhenwQkSvtAyiqUp/EWLJkg5KZeyj+q4kZTZhOvnfEnGU5Casut6wn
         KnVn7Sj6XEc1jRZI9BDZlpZQPNAyJVygc1yEXbf4rBxJpVj6EGj6VhJIfz4Xf7WMz5lL
         BJWawQiDo9J5PIFe5hB9ZAuxnMNI6ATsh2/6teBxDiygroZvYrrTuvZRLE1zonwGLuCC
         Xuc4iGoVy6ic9nnSZArIsDKqAb2/Y/xpEeOUJpzeanpDn7JpXtF9KnxMQv1zmVlyueeJ
         Yuzg==
X-Gm-Message-State: AB4q+uEI1x7i8+w5x4r7sDdyOZ029GvgU+l/MCMeAT5rD/Ljy9dadh/+
	b8fwUdKLztGiFdjlTa8VAd9TuSlyUOlPwslcLT2sTLcyGGTOQQt1ls5y+Y3PFPJ3k+c1sWmT49u
	lCkWkWOSN7XCFjco3XqiBujyrCZoZbwX6Kw==
X-Gm-Gg: AZFdTZdYNlNdACNu31N96hcxUz2kL5yN/LISmzt3pdk63d4SZElOzciupDPZy+wcFiG
	tVRafV6skRWQpFj0EkS0w2ficRhDhlI1eRVlsgbQPUKNsKUZwwQWxD3CIoU2q/BfownIjflNibq
	BhSDqi9xevTp6sTY9lUNFm20V/tDghlR6hph2KFCr9B+6ZpHHoIeQPz+1o9Vqu1h29/kbUOSu04
	LNAGS4AGFjUNs8JyrMCfYExCMt0wvX3Mve4P+7b7w81spmOnYTWcLvgumMFsviCPPU9DYL+yWgD
	4QjHTJGUgeKEGwu6e86T1f26ku7qBGU0OCR5+pRZ9XoXEmmBvTXpFnPqvtkdJNMDt+Hp9rotAWM
	ehLET+5LDijt/0G6TyA1/RPIdITmZlunHlV7yoQXnfY01Huhp2sEk+sFCMsT8L4wwWfAgWSFe4k
	UAzTqtcRnTHEiOm3W+7UDjPOnjU9C499nRGA6cNQEf4dcekQ==
X-Received: by 2002:a05:690e:408c:b0:682:2717:8e16 with SMTP id
 956f58d0204a3-6822717939fmr3787966d50.68.1798505337598; Mon, 28 Dec 2026
 16:48:57 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
 <20261228-bradfitz-vop2-endpoint-interface-id-v3-1-71187a4b0368@danga.com> <sashiko-outbox-290931@kernel.org>
In-Reply-To: <sashiko-outbox-290931@kernel.org>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Mon, 28 Dec 2026 16:48:46 -0800
X-Gm-Features: Aa3M54roh3W3pHGZujFK1glkJCYJgf4PY-KncoNDlvJxEZvTlFiC5Uygna2JQ5M
Message-ID: <CAKPOmqOFGmuLYM2J1dYAAAw6u2Q8=oe6iu5juvP14Gia-j+KyQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] dt-bindings: display: vop2: missing Signed-off-by trailer in
>   commit message
> - [Low] dt-bindings: display: vop2: endpoint reg lacks upper bound and
>   per-SoC IDs
> --
>
> commit 0ae5405589bc50b32e4233160717e794186d4341
> Author: Brad Fitzpatrick <brad@danga.com>
>
> > dt-bindings: display: vop2: require the output interface id in port end=
points
> >
> > The reg of an endpoint under a VOP2 video port is the output interface
> > id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> > not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> > parses it to decide which interface mux to program, and id 0 is not a
> > valid interface.
> >
> > The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> > endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> > reg =3D <0> instead of the interface id. It had passed dtbs_check, but =
at
> > runtime the interface mux was never programmed and instead I was left
> > debugging a mysterious port mux done timeouts and flip_done warnings
> > that look like a VOP2 timing bug.
> >
> > I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> > a vop2.
>
> [Severity: High]
> This patch is missing a Signed-off-by trailer as required by
> Documentation/process/submitting-patches.rst.

Ugh, whoops. I had it earlier and lost it during a git fail. :(

> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..21a2b1248232a 100644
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
> > +              Connection to one of the VOP2 output interfaces. The reg
> > +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> > +              defines from dt-bindings/soc/rockchip,vop2.h.
> > +            properties:
> > +              reg:
> > +                minimum: 1
> > +            required:
> > +              - reg
>
> [Severity: Low]
> Should reg also have an upper bound and per-SoC constraints?

I tried that earlier on (with an enum of acceptable values) but then
looking at git history, it looks too fragile for its value, requiring
maintenance when new values get added, which has happened.
Checking nonzero seems to be the sweet spot value-wise.
