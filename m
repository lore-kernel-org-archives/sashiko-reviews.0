Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241576;
	b=WH6Im86ua0LukUBtUHw51ifOhvd+9Qc+z7TeVL+VkB6QHR/59KjbE1NdxeMVPo7fdRFO
	 oPbIfuQDS7FkDLvhQLr/oFYMv9F+lQGvSZXPzdAN5ErZlA20Qi8wze5uRL2l1PWSGaC4j
	 pAo7oP9dd/eQOQVJAanwl2E1ETs3q9MOGOaL7k/w8DDR86BYvjwbdHPYdTsJ1UGGNW1Ga
	 SaoMGU/bu9Z3rUUEvTY1GmTqCeMaKwbPItzWeXf/MyPyUEuaBy1isgW2J/7bBY6PS5NBJ
	 6AJh6Z+m6HgCA2BYAPWm5epMT9z5vcCMTFEXM8MmQPRO+8CXvhq9clJcgxftC8rU8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
	b=pkizzXaopzJX4RDSZ6KoMDOhCZ50AgFem2ZRbBRgA3ofKJexGI2wtDUyGMGcXHMTvZQI
	 a4eidtIjzhOWNaZojh7Lw2XSHFFOdNPkDZppzc6wdq09+DBBQxLdGvbvDqXcg1FRPIpuO
	 dcBSp8NJkExUtCyAYvQmY5kYZjpE48yoKWBYZZylMBi+2dyy5KYkqxzbpAdyrJixoLvoX
	 GN5nX5Yo7KNfFneei5JgHrharXwEBWPriN7DwC/oOL67mqgvlaBmIjfRgpyX+v9BjcUVb
	 zAYDn5tR8s+FTFVAJMaligoGdNHj29dQdH3Atn/EIWMoe8laFWndXp00onKV+P71Wcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9eLcLlf;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0809A606A330
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 09:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0809A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9eLcLlf
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so18523175e9.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 01:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241573; x=1797846373; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
        b=u9eLcLlfTp5CvGR1bW2b2N0ZS5mHq/uP+GCjmjvw7LnWhN/2heB08US8NQVZQBOxPV
         CWMqyx+irJIObUeJ6R2Ql6/giBS87jj33w3ESqR804Waf/0om2GWq/wCXe9oFXwxkbZk
         Aibi+p2lKIdgpAU2LfDDCcQoW14IiPOSJLs3eepaqk1OhEZ++y2FYODqpcJT66DJS2I9
         Ad0mAqlyXgJWf2ytZLLZror8+1gSR591eNfmsK39bMWj/nLrn4VWqln4Dq/Osp8Uu6N6
         FWlvwxpwx3wPXDDuKm5XPaWDpEbFqfgaVFrh/AqX3u2V0GhcuVoT9/3YYN0zTsgIHvp8
         csgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241573; x=1797846373;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/sfGyKwVN6s9PQuwp3Ec6GNLzmNFQkLENbU89h37PU=;
        b=d2cjm0S98iaeTnYaxypqM+QL9GhtF+apQR+Xn1VsrqfACIEEtRXLCEuTSxo40tiwH6
         nbdwOmoE2JgGCB/Mk3KmOzFEXY8b53DwqoiWbCphIIiwUVFCD3pRZGcgaIFJYDwBwQk3
         YMLC6GwQRVVuSXiqpVaR0sZiSF6wZ0QGjN4ot4ouAoPcNrY8hlc4ROb2GfWbJVfYgqs6
         fLOHVNyhgVrL4RwslkmofbxFrXchIlOpWo3oCJQPgRzdSft1AY0LR7OEkhBF1xtPmNFF
         9KcHbyaR3fXu6aI5CysXbFwCXsftksHIKVyvH+HPzoBURoWFE84q/VmkpIa3BbQCZkHm
         s12w==
X-Gm-Message-State: APuU4Z9ea688Ag9jsws6EU4grpY6TJssSoowazhFBFmHEZFK5utwHN6m
	OOv89goL63bPQ0dwLXJBPyKto26UTjElPEH48McsyXQEFUTCvg5nnCeJ
X-Gm-Gg: AZFdTZc9MMkBw1ah82puWZ1ExO3BgQ1MYquQ6MHMnqSfr7H2jZvkCU3OjUo9F4MjtI1
	tX5Jh7ix9M1ti81ArGWw+e+xq4jeqdtYcgfK7Nz5nLG3pjujw9/S7vGU0wb5AKodupTlt8d6Q8x
	YiBda3Nu3msPT1EEPds/4/JTDVlDwVwQMCg4X5t593k2S0isdMXTlxa2UN+OeNp5GkEyep17dXc
	kn3VacgIxV9p15uESwmYnGLNTkJqvmdDI79Tja0uO04j2Xhyu/4wykoV1eb+obLJEBXb4GCMHaM
	y68H0uW7500tLe0lMhQ+t0OIb+Spi3cFt3objeV6vqmMMsvyWRuY5DIP+upzga/C8YQzuD4wThv
	6CZ6241QA9j05tTw1L+nhr8XwD/4FXK5U+hFHF+zvcrrNvbAxwzkcZgBclOWmqRrI9NwWiyEsqL
	gkFamk60pBqxncFuqunDfdKMs2WQi9sKLsJydgbSYYPLveUGjOZJFbEFU/quprXWhty60TTdJ77
	fMadBtCbU52Gt8tvTbQAH53PpRQE4doS/LRFrCiPG4GKqUdpAjdlx3zpkanD3ylz9IcAWZd8WGj
	88neN6HxWdkzg60NMOogutFggEkJqPraubYb/db/E0y8oo9Z/JL2QnGYxA6XmxganA3JhrQ4P7B
	TQLI0i3P6lKVBaOP4scVlF9FvQXDA
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc34d4c004mr127845695e9.19.1797241573123;
        Mon, 14 Dec 2026 01:46:13 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm170031415e9.0.2026.12.14.01.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:46:12 -0800 (PST)
Date: Mon, 14 Dec 2026 10:46:10 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
Message-ID: <ukuow62iczxja64s25r22skg2gw73dll2nui3hxrr56wwcx2ok@7krklucjnw44>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261587@kernel.org>
 <3sdt7uhemzo2oiva3piagqfvkzz5axbc4h57gsreoqpvjdonsi@ihkograacajs>
 <20261211234102.GA2438715-robh@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211234102.GA2438715-robh@kernel.org>

On Fri, Dec 11, 2026 at 05:41:02PM -0600, Rob Herring wrote:
> On Thu, Dec 10, 2026 at 05:56:25PM +0100, Ernest Van Hoecke wrote:
> > On Thu, Dec 10, 2026 at 04:20:31PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issues to consider:
> > > - [Medium] of: property: fw_devlink does not traverse gpio-map nexus
> > >   nodes
> > > - [Low] dt-bindings: connector: toradex,camera-connector uses base.yaml
> > >   meta-schema
> > > --
> > > 
> > > commit f71219e77617983b4e772f46312d56eb51c457d2
> > > Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> > > 
> > > dt-bindings: connector: Add Toradex camera connector
> > > 
> > > This commit adds a Devicetree binding schema for the Toradex 24-pin camera
> > > connector, modeling its sideband reset, power-down, identification, and
> > > power-control signals as a GPIO nexus.
> > > 
> > > Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
> > > 
> > > > diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > > new file mode 100644
> > > > index 0000000000000..27fee3defde7e
> > > > --- /dev/null
> > > > +++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
> > > > @@ -0,0 +1,81 @@
> > > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > > +%YAML 1.2
> > > > +---
> > > > +$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
> > > > +$schema: http://devicetree.org/meta-schemas/base.yaml#
> > > 
> > > [Severity: Low]
> > > Should $schema reference meta-schemas/core.yaml# instead of base.yaml#?
> > > 
> > > Using base.yaml# causes dt-doc-validate during make dt_binding_check to skip
> > > the core DT binding meta-schema checks (such as cell, GPIO, phandle, and
> > > keyword validation).  base.yaml# is reserved for generic common
> > > consumer/provider schemas, whereas concrete bindings use core.yaml#.
> > > 
> > 
> > with core.yaml, dt-doc-validate fails with "'gpio-controller' is a
> > dependency of '#gpio-cells'". A pure GPIO nexus has #gpio-cells but no
> > gpio-controller, so it can only use base.yaml.
> > 
> > Since the binding has been discussed before and was Acked by Conor, I
> > think we're ok here.
> 
> Congrats on figuring out how to bypass most of the meta-schema. You must 
> use core.yaml and that will need to be fixed if it doesn't work. I'm 
> adding handling of gpio-map now.
> 
> Rob

Hi Rob,

My apologies for that, I clearly had a strange misconception here..

I see that you already updated the meta-schema for gpio-map, thank you.
I'll make sure to fix this in v5.

Kind regards,
Ernest
