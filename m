Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832867;
	b=HOGueCt8U5sip+W0VDtQRikOEUxPoKuCy1Cwckkrf8+SostK0v6o0BG2DTNev6bL26dg
	 wjDgHakj2qH9L1Sr1NEUoib2OGU+6UAoBdby8XNO3WangfbSE7dq0a69T3pXLVSacRBWn
	 9EuXy9n/UokikengnRcy+Fa0wQG9+gttHdQqxC424cV/Z9+RacJYQahQgXBPc0mMFweai
	 v+IT/qluuM01kpgD9y70Mo/VMrVhYiJLQpQ+vuuHf5SwwPEZcTJvBHvzsFEO/S+chZ26k
	 54SqTnQ361TQPuuWPxRqpDxf+EA6iffgsaYQTa+orj5em6alDzoREXP2YTyflK4GrAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
	b=23hTkBwtSRLXL9NSax47FBOX7QBZ/k9XEtjkgowiS4vnYXpS+518PypZkZSZVjxDUJRY
	 N5nfXsStk5rfrS7BBvn61LkIqnvhIO4EPbJM+KRsLwKf9uGZP+y8s7qZHRCjERiEi/FyW
	 jXKjFwNjFPBoyJsbYm7S4Wbfaoemq5UNLPU0H3XUYLHM/yDFsrNk+4fkKqcmg9N/YTj/p
	 UHKS19SgbDt4TAG2skilr8KuUeapaUvcgcC+39vbsqN2tokD2DzV57Eu0JxKbFUwqkT5g
	 6TQq4xhQJsToMdqEYJpRJ+aWcZ3BcfEIStlzbrIiV2r/Jj1pucWLpLvwy0yW0fo43Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMq9tfAf;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379B9606A33B
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379B9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMq9tfAf
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso9807495e9.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 08:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832865; x=1797437665; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=VMq9tfAfZqXcD8Mew1Wgvuz9CPnf2izEB/wLai6fMffIUN0X8P7YO4HuVyUVz7AwAc
         ZAMoH3MFTgUF85PSaqByyoJvF4Gk7dR6rBPbdz7q7vTDB3JpSssrVsgLVvvVl0gNt5AA
         hJz/G9OL7HfK3dw+2nOcB6bSNb2T3IfvuCVXnWyHYin1xBXF1CGwey0WUeEK5bjb8gOL
         nVbe7zp3oB4oj+FLC709uy4eaYP3ETbakwrWGx5JaOpRcVq+Q6E9fctXivKVgTN4cVdC
         3AfeyR54N4EiLUIxHVM+/g7cw4UuXeCUrS7JvWBQ7DKYiCFxBPV1qcFjV8RP1ktDHZXK
         w+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832865; x=1797437665;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=2aNcKBMs/LB5QmmdmLSJE88URYrRTIoSFXEXxTzoRSKrCvyjTV3Z/tQp8CohsBppCJ
         CLOvfBbMi+dHKIfCSrnyoTqotinaR12jKbhx20vPTYAa4s2b43TavASnET3M5L0142vJ
         MmHvY515qdZiIhGCY9RMjcIXxWM/lz/kIHO17F28SytnpSQQwkPv6tIR24Y3WLSaZ37e
         8qzD9+dOs4DCsro2IaDcm4IxDTrNQii6Ag+6XMI2xH5Ejbj4v6afpBvIIPYLQTF3r0eq
         9Xdp6IypaLydeo0ZzNXd3d46QpjI/v0gIg6ODt67aG8HI/lGPsd2zDYxp6NIKD4eyLpW
         KdRg==
X-Gm-Message-State: APuU4Z+eL0hDHZ9n0bi5oDpBpDGlNEHHm28DbWitoV6lERl2p10IQTyb
	84de3194xIO+vU4hBS8UXZY6KH+Jr15AUTdjIWY5WvGRD91Z80gkN+Hcn3ibJ2Mr
X-Gm-Gg: AZFdTZeitLb2LvR5q8S1KjkBIWj+Oly9R4GoZu6HurQRJms5G55NfMtIqMO2gWFnCoB
	ZxBs0cqap3BlzqEV5++MjGS4Sy4lTlljabQCxU6PtuT/0BS55Uf2ST0OYF1daH2Ts7zM1t6hFHg
	gtVHJWhRk/hOsVmoYMqpfHy17+pjtOmXTFI1g7PNjPkEP84z+jLRGJeiWTCUPFN31yFSIzqBoNi
	OhOA4Eu4W8gfYV8YBoT9OhCdRLouLeAESabc9Uzq1Pt940N3jQv5LtAAtg4B2RGTMP+AJujjJXy
	dSMIKvMk7j9ijWtZhNm8I+z7A4zQrRRKkt2sq+HNKT7tdDECHRFf95TxhYchSk0KMtbIDqg0wYv
	cSJufzjYVW+nEeU+YFspmC2M3oZPNQ0N4FHFIUQbAbEeN9SQ0RXyvBlba97MIeTweH4s3E8K87I
	/hpkCnXa0W74fz8jRfjLxqhWiP09cDOLMUk9hbMN86UXsDkBcrIxmQbzHRKpEFZAeB4sU/gplz/
	WVLxvZHqVARUhanMLBfeRsDVbDXZgo2Iaet/YnHphxmTIU3D4LVQMRL5fxYITaI235LFKdiz1yv
	kWXNonXWhp0s2ygacOR2qlDhnROVMIYUVNiR/QL2g+N9fxyr6Ar9WEY/GTnT1aUyLlePUPSxXIg
	Bukdz8fDkY33RIkUr+Gv45SeDD1awB1J8PgUHAYrFb7OsAPgM
X-Received: by 2002:a05:600c:6388:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc0ed27e1cmr63348365e9.11.1796832865386;
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm48309235e9.8.2026.12.09.08.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Date: Wed, 9 Dec 2026 17:14:24 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
Message-ID: <bgmx7yfxjcgcpxakgjjjfl2pqzwwltgquprxvaunfqb6r6ubxu@weqxkwmbhicc>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
 <sashiko-outbox-258526@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258526@kernel.org>

On Wed, Dec 09, 2026 at 10:38:46AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] of: property: parse_map_prop() NULL return aborts
>   of_link_property() early
> --
> 
> commit 62c2a68c52f4746073c3461094b098c6741b3a49
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> of: property: fw_devlink: Follow GPIO nexus maps
> 
> This commit switches fw_devlink GPIO property parsing to
> of_parse_phandle_with_args_map() so that GPIO nexus nodes are resolved to
> the actual mapped GPIO providers.
> 
> Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> 
> > diff --git a/drivers/of/property.c b/drivers/of/property.c
> > index 51db25cbcd4e8..3237361704d6d 100644
> > --- a/drivers/of/property.c
> > +++ b/drivers/of/property.c
> > @@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
> >  	return sup_args.np;
> >  }
> >  
> > +static struct device_node *parse_map_prop(struct device_node *np,
> > +					  const char *prop_name, int index,
> > +					  const char *stem_name)
> > +{
> > +	struct of_phandle_args sup_args;
> > +
> > +	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
> > +					   &sup_args))
> > +		return NULL;
> > +
> > +	return sup_args.np;
> > +}
> 
> [Severity: Medium]
> Can returning NULL on any error from of_parse_phandle_with_args_map() abort
> of_link_property() before it links later entries in a multi-entry GPIO
> property?

Yes, for an entry that its map routes to a disabled provider, and also
for one that matches no map entry. The same applies to the PWM and clock
patches (5/8 and 7/8).

>
> of_link_property() stops iterating on the first NULL from s->parse_prop().
> Previously, of_parse_phandle_with_args() returned a disabled or nexus node,
> allowing of_link_to_phandle() to skip it while iteration continued.
> 
> With this change, if an earlier entry maps through gpio-map to a disabled
> provider, of_parse_phandle_with_args_map() rejects it via
> !of_device_is_available(new) and returns -ENOENT.  parse_map_prop() turns
> that into NULL and terminates the loop early.
> 
> All subsequent valid GPIO suppliers in the same property then never receive
> fw_devlink links, breaking probe and suspend/resume ordering as well as
> sync_state() dependency tracking.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=2

This seems like a real problem, since the of_link_property() kernel-doc
says that a failed attempt to create a link must not result in an
immediate return.

The impact is probably low, though: the consumer itself still probes,
and no in-tree DT uses gpio-map, pwm-map or clock-map yet.

One way to fix it would be for parse_map_prop() to return an error
pointer for an entry that exists but does not resolve, and for
of_link_property() to skip it.

I'm not sure if this is something we should fix now in a v5, or to fix
in a follow-up.

Kind regards,
Ernest
