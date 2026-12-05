Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495685;
	b=Ob1PV8yAMN4i6OWPiDE0hdpLx5namq92VM02GRQv/tcG4DDdbYJMnMqs0jPR4rbj84Wq
	 IFnlkeaDA6KMZxf6FPDeVRyjVBDwASfHQHfFQjMDR1wRnrNA9qVnA2g76KWL9xcdX6zjs
	 BqtMR5F5PWzuTw64LWgtOcW07INAgcOwmWSeMG1AQ+YGa6XYTRtYiJr30sq/yAmlhCSTB
	 AfbmWMtnrYHI2QsAXH8w4QdQNm4s36TlAxyr725ej7SKz5LQBek9FAik9UBJ167b7cV7R
	 BoixRxNzl1a4ewEvsCAoMShvzzNBdjQN1idpJlxFn/TgBEg2TTNdys/E/PmoHEYVcJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
	b=zU8yrs65NxTDs1yuy8a92/dRSXDC2K9ZUyfdMhaoK8PziKosqEw/RqFLwsPFvC56PlvO
	 dqXDd2WyJwwbac1Z56N10qW7Y6sii4idXWQk6Qy0bBG8vdUb1IYGGh/GXiHeZ9XcyPYrC
	 cjKAz0eQbEsEPxB6bOxJQGXdgTezUZPic//uhGzuFiuMaGkhxMiuNztgKUckq/YccW7GC
	 IYV7kG3m7ODYrmF5CwKCAZpsJ9SReFjb2j1JUnoK4y4cpUeev3moIaLCO/TYLWBpRBQaw
	 3ZXEBeq2/VJTabhdDCVB2zJJEx1dW2RYAfgk/iZFiNqgh0uQ8KKDcgWn+irmbn1I4Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otIVXkoe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A512D606A332
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 18:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A512D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otIVXkoe
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5361e313e63so23342661cf.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 10:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796495683; cv=none;
        d=google.com; s=arc-20260327;
        b=YMW4kkUmKOL9bmr02VWvP11C9MeY3bPj99HQckGwlN22e/2QRvGJ5NX02hMycHRKAG
         3CVl0CRm4JnFy8FEK7Oa7JwAKDzbHcmBVMn8aaBCZ19kX9/8yjgziK9GiXF/jdqWqkBu
         5n8BywhVQRTo2zmwzveyTELlk0Jr/AbuN1sDDCxnN+HKTjKpbnWbwsskTbeGMo/LFdFh
         gH0+ozU5+e/LFYaNGqqCU+biRa/3Squgds8diqvlDzPIYU+3ICqXvHwpIxh1sfbPeAvy
         gxVHex+K40GDGrrsUBUihJBh6+jnEVUxq1b0K6negNq/5ESTQnPxrW66c02j4UObZpQA
         wDsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        fh=6FqcXRee7M69Mf2htSjGm2mQz7KRFFvnPJ1Pq4RxzEo=;
        b=GI5djCM/dyhrG/w+ax8cPvSxmoIKUCYnA9jbtpY6ES2rmVDBbh87TybnGHMvtvHMHD
         nchL2p5ACWmZc36JGjo96OoWVVvYl7gdUqGViK5PjRIFu7Dnxab7mD/VZTcVt01zc/jH
         tFPAJjrnvp2ou7fIbU5NcbPWVmKdW8bdlommyuiEsa5FXu1U0byoLup2P555QpTdiCno
         GDe3npFdrOc2GUDvwa9pLkv2uM52p+oFDTCO28m3Nu4C84A1pG4fgxUNfPcnIoWP7DnS
         JksD5nuR9WuIFFURUngRFemFZQx7+7G/1d5Jz3X28YOTXECXcc1vI8f5ibMaR0osaxCo
         1l+A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796495683; x=1797100483; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=otIVXkoeqnDsVXVY6n9PoqyHRtSfHAjAlIf20bngRJ17tpV3KNY//8JSCCc+aKmlR3
         Qv/CLFNvWFAVVoFVawYAxwVaIyu+TFq0e6GZdv07RCu9dK8eTOYreT/JCK+vhViv/nS0
         iPj+qib2l26jsN875Bj7QDGVhVFxHys9r9FpC+ZSG4iw74Bu9Ow4dmG0ENi1AnIFtN9b
         BDMZXa+JJN/6Eg3TtqiFk810CjRz5ddqWwwNfE5we200ld7GP7/i29mMvMPej0WxXtN5
         IE7bB0Ej/v6wQV75Nh6gLhcnfV9v6za7wcho3SKqLbBNAa3Fj/96rFcTPm3HwXaATyOp
         1BIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796495683; x=1797100483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uwqjtFV0iIu/lFGKrWgJVlT6rPWTVnLaOI0kBhipByU=;
        b=C7PerTVBr8YHgeGphxolcfTkd7Ln0raug3WYip06XA0PTW5seepsmD1m5EavWp2pgW
         ZQZcO/1hDva7PQYm+K9G3WxE3oqj1E6oospJ9m/qJVTs5diLFRxuGx3T2RKLuDxeInHu
         aMDBKFFF2M66iXN5CjCVKNI7qwGZamW1uDyQ1NNiOl46BhLFfr6SNg9OEWJb2X9CtSwU
         /l6cFhZar5Vf6V3bQ2fkXfmxPtdxyacwcVgixktxX41eM3+iJSOXLKQevDjnRblbhXjf
         wwTNgTvcj1/p7AY/XFL6LQ2I+htZTXOBKuPmVeqxjKtmjOo1hltyVVSkfodv/tqQ7MwA
         B4Ng==
X-Gm-Message-State: APuU4Z9ru7TGGicGKAbOayRQtUTgdWWBhqEez1zYS9McUK2wRNQjdqiF
	cWurKKKrF4jAeRTKpb6TqBLKOSvyI6CUDl1gFIKaQkurDmbTDBnw3Kv5/FrR02RpokNL+WFXYcZ
	a/UQckNCsTQWzQmAKANXVgTjOtAF2WdDyTL1w
X-Gm-Gg: AZFdTZdDi5y5+kRq8tB+7KQN3UYVlqg9tAhS8zDNyvGgl6ETctDN2HNwh8XA7GFJgqy
	e1laYDYZfU2WQseL4lx03S1C4j4M+pp8h2xq8tJf1Qa9HLokmxSi34LomB4o3RRWAJZOr3PYgvv
	0XXtIkcyDUy4plj9//xPn4RkhZUjea+O0dfybXxhuYh1V0s87jT8P+gP5xkk2jotFTG8JuJfDSH
	rmQNyiQlRIfgwYHbcge45ujJzIcEUzYjpTMq0fId3VJfEo0oyrkjg4pT33B77dQQSksF4I3COUd
	BaeCoayz3V0FXK5aLJbxNCMQQUIwaaRA2nIfet2pY5f9ITkTQyvl9jcX9RX8LKnSFHKQk+UOmYS
	izKZS5oqNwZFC7HyTy8jVYW3glJI0Z2o3LL+bWCyY6pU0vpDgcQ+Yjy4tHOGXUyx1Ado4kaV/nc
	GVgQ3AjwMgI3taofAms31rU+levhw=
X-Received: by 2002:a05:622a:1f09:b0:55d:1944:a2a8 with SMTP id
 d75a77b69052e-55e38d78f9bmr77303131cf.50.1796495683159; Sat, 05 Dec 2026
 10:34:43 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com> <sashiko-outbox-251754@kernel.org>
In-Reply-To: <sashiko-outbox-251754@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 5 Dec 2026 18:34:31 +0000
X-Gm-Features: Aa3M54qjep_P83JbsqRHWt0NXQl-zvNNE5dmcs7qLrMTiWaRRN_uCEYzvl4gtzs
Message-ID: <CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=ttLaaM2+gPD2d-jw@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: serial: RZ/T2N compatible rationale contradicts
>   RZ/T2H schema
> --
>
> commit 6726688cff01b759b63a07dc6671eeb693fb433f
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>
> This commit adds the renesas,r9a07g076-rsci compatible string for the
> Renesas RZ/T2N SoC to the RSCI serial binding and applies the existing
> RZ/T2H property constraints to it.
>
> > diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml=
 b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > index 85ebb3056066f..4fc9a7b0a9e89 100644
> > --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> > @@ -14,6 +14,7 @@ properties:
> >    compatible:
> >      oneOf:
> >        - enum:
> > +          - renesas,r9a07g076-rsci # RZ/T2N
> >            - renesas,r9a08g046-rsci # RZ/G3L
> >            - renesas,r9a09g047-rsci # RZ/G3E
> >            - renesas,r9a09g077-rsci # RZ/T2H
> > @@ -102,7 +103,9 @@ allOf:
> >        properties:
> >          compatible:
> >            contains:
> > -            const: renesas,r9a09g077-rsci
> > +            enum:
> > +              - renesas,r9a07g076-rsci
> > +              - renesas,r9a09g077-rsci
> >      then:
> >        properties:
> >          interrupts:
>
> [Severity: Medium]
> Should renesas,r9a07g076-rsci declare renesas,r9a09g077-rsci as a fallbac=
k
> compatible like renesas,r9a09g087-rsci (RZ/N2H), or are RZ/T2N's clock
> differences missing from the schema?
>
> The commit message justifies a standalone compatible by claiming SCK on
> RZ/T2N is fed by a CPG mux rather than a fixed bus clock as on RZ/T2H.
> In fact, RZ/T2H already defines operation, bus, and optional external sck=
,
> with r9a09g077-cpg.c driving sci0fck from CLK_SCI0ASYNC and bus from PCLK=
M.
>
> Meanwhile, this allOf block applies the exact same interrupts, clocks,
> clock-names, and resets constraints to RZ/T2N as to RZ/T2H.  The follow-u=
p
> commit "serial: sh-sci: Add support for RZ/T2N RSCI" also binds
> renesas,r9a07g076-rsci directly to of_rsci_rzt2h_data with no clock chang=
es.
>
> Because Devicetree bindings define a permanent ABI, omitting a fallback
> breaks compatibility with existing RZ/T2H drivers if only the upstream CP=
G
> mux differs.  If RZ/T2N instead has distinct RSCI clock inputs or IP
> differences, the schema should constrain them and the changelog explain w=
hy.


RZ/T2H hardware manual does not mention about External clk connected to CPG=
.

From the clk frequency driver needs to distinguish External serial clk
for RZ/T2N
and program the  serial register. Currently the driver does not support ext=
ernal
clock as we don't have a board with external serial clk to validate
the  feature.
Binding describes hardware.

Cheers,
Biju

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-t2n_seri=
al_bindings-v1-0-7d98125dce02@bp.renesas.com?part=3D1
