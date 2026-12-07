Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622600;
	b=FEl52idQtws6JXKXAwP/Nsq6gi6HRNYWDw2AnSWk4aTSKeggxupIxO65qn/5SyPytYUi
	 prVGU5tBYG5dPN/a/PhE/pXo7uXvmqzk3JV/q2Gj8+MjIsa8GtKYaCAaJbtPysOJkcD+h
	 Ea1Pf39llC2bdm5sFN5I9K4z+sTkaDyqStKwwt5ikX/zhIx8yeJpBd6NYYZc8PawOU0z/
	 60tok9nH/xyYUvvHnE6flFp/iWEWlnk6ZbpW0jHAZpYJFDAfD7VzAr5Vz/N8gh4bQoQTy
	 9sntxhF/DDs7kYtfvPpP6jJglnvL3B5M5KCsz7VEXU7fHZ4HHPi2LaGzwsHOClEkC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622600;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=fLVv2nShzX7EncVu4sPYOfh4Lr6kaMg/Zd9GsNrCX2Y=;
	b=KV0KB1uX2uRNEAtLmx1+CFRGGLajbddcBSHqzXfvohQ6Aijzxy4IxpCrH8OJNuPTlHeJ
	 yIpwVqG4LLadohtPpRKXgBcVgg5x/1SYcHaifegzjrzLPtcvL5tbgD0um5gJm1nSM9SY3
	 /+mNw1CdQw+kH6hQ9r2l/EVveokexlkhnYn/yxkZORKYsF/Ij7km+5wWh2RppqKgYhMo4
	 uhf3+AP+VvzcjRyvC+Es5/lUevIYY0ICNVDzep6WYoYJMV/A8qh+/4hJLwBFO7qHC2DlJ
	 U2I2udcpfA8APiD8o/0Xefh6Ev6o2FBIc6BtWn75K4H/mcmkc8PArQdSF/hVaTIPerA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Q8rFvbUt;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64B54606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 05:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Q8rFvbUt
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 5904B20B7179; Sun,  6 Dec 2026 21:49:58 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5904B20B7179
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796622598;
	bh=fLVv2nShzX7EncVu4sPYOfh4Lr6kaMg/Zd9GsNrCX2Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Q8rFvbUt31gqnCgYjogIxeu58SBXlnrhaPgtOEnPrQMjmUFOCnMWXL6GK4HAIIqhG
	 xnDn9k6HOSsO1bMHD3q2qr07bSiXUXystTn8rBvkMXzOK+BV5hPgYMURq0WTzh3HFO
	 qgRNzofIbLXoU9Y1O/ShC7ADmOd9HeZ+XDgYlNII=
Date: Sun, 6 Dec 2026 21:49:58 -0800
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next] net: mana: add XDP RX hash metadata
Message-ID: <axZJBv3r+mpbEzkz@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261203113055.431519-1-shradhagupta@linux.microsoft.com>
 <sashiko-outbox-249687@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-249687@kernel.org>

On Fri, Dec 04, 2026 at 11:32:16AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: mana: NDIS_HASH_IPV6 shadows NDIS_HASH_IPV6_EX in
>   mana_xdp_rss_type()

Fixing in v2

> --
> 
> commit a23000e64af6f7600430222158d1aa0f1d0fc454
> Author: Shradha Gupta <shradhagupta@linux.microsoft.com>
> 
> net: mana: add XDP RX hash metadata
> 
> This commit exposes the hardware RSS hash and hash type to XDP programs on
> MANA devices via xdp_metadata_ops.
> 
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_bpf.c b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> > index 494267b3069a3..5aec18b1940b3 100644
> > --- a/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> > @@ -10,6 +10,54 @@
> >  
> >  #include <net/mana/mana.h>
> >  
> > +static enum xdp_rss_hash_type mana_xdp_rss_type(u16 hash_type)
> > +{
> > +	if (hash_type & NDIS_HASH_TCP_IPV4)
> > +		return XDP_RSS_TYPE_L4_IPV4_TCP;
> > +	if (hash_type & NDIS_HASH_UDP_IPV4)
> > +		return XDP_RSS_TYPE_L4_IPV4_UDP;
> > +	if (hash_type & NDIS_HASH_TCP_IPV6_EX)
> > +		return XDP_RSS_TYPE_L4_IPV6_TCP_EX;
> > +	if (hash_type & NDIS_HASH_UDP_IPV6_EX)
> > +		return XDP_RSS_TYPE_L4_IPV6_UDP_EX;
> > +	if (hash_type & NDIS_HASH_TCP_IPV6)
> > +		return XDP_RSS_TYPE_L4_IPV6_TCP;
> > +	if (hash_type & NDIS_HASH_UDP_IPV6)
> > +		return XDP_RSS_TYPE_L4_IPV6_UDP;
> > +	if (hash_type & NDIS_HASH_IPV4)
> > +		return XDP_RSS_TYPE_L3_IPV4;
> > +	if (hash_type & NDIS_HASH_IPV6)
> > +		return XDP_RSS_TYPE_L3_IPV6;
> > +	if (hash_type & NDIS_HASH_IPV6_EX)
> > +		return XDP_RSS_TYPE_L3_IPV6_EX;
> 
> [Severity: Low]
> Should NDIS_HASH_IPV6_EX be checked before NDIS_HASH_IPV6 here?
> 
> For L4 IPv6 above, the _EX bits are tested before the base bits.  Checking
> NDIS_HASH_IPV6 first shadows NDIS_HASH_IPV6_EX whenever both bits are set
> in cqe->rx_hashtype, returning XDP_RSS_TYPE_L3_IPV6 and dropping
> XDP_RSS_L3_DYNHDR from the hash type reported to XDP programs.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203113055.431519-1-shradhagupta@linux.microsoft.com?part=1
