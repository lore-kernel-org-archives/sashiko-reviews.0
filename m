Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301356;
	b=LH72tmTnjzYzGEY0a1aZTRjvWqsK8A8IA9mYrZhDjZtDvggyb97lXV+sdiiQ/CrvNBRM
	 gIwtznBf0iGKwayekoU6KAAjA5DH1iluRPsx4fNR8eMUyK+cCdUSrFWvFpfFiveXCF18q
	 YMFR2HLX1FFLJXm03R5SXOLwlX/DzfhDFaCLKbZYuNZ4SP8CpMomeNWynmXDCSkYDCUBh
	 QkkxIOlYSz3ozRFfFo+r5wQuqyGPCDxLujgYhiK+VzGX8QPkwRwpngIEAV6iX1isfiLp1
	 88xs2KpLdGhW4R1JIuv/23KxjQyXc/6KBpu3lS2TB5xC6eO6wjJ+QRAmqusm/c+Y66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301356;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=JFo3Ng2WgyJUnpsoZklTGxK2/J68YhTAqdbX4+PcKAE=;
	b=jeIMDoJWWhGALLAQHbjtdyLrct7PEaCLhTh9fm8jpfnYvUpBVddkPU3QGoqruWO1NVcq
	 ye4IJlI6XI64JCMAfMuiHw0xdu+nFxUrD8w512+ZQ1xoowqh48FwtnionG8COMNQA3N4a
	 se/k+ZZai4UKnaIqnVqez7opDurDVhKLziRK9R3IYjUbfc6kLuGjk2wyOxBtVsfkQvwjn
	 7n3FP5RQc7t1xSNu+pdSLkZxKHAv17ROiZP6dCAw8+hJAbyIvja0xZd47NY4NpFVkroCZ
	 5vwMnNfYW+EZl7iML5fvwufIzwfIrRTqIHyCOPHO3w4/JoruI+NtqLBdkSqsMkXireA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=PdrO1FhY;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A50B606A31D;
	Tue, 15 Dec 2026 02:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A50B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=PdrO1FhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=JFo3Ng2WgyJUnpsoZklTGxK2/J68YhTAqdbX4+PcKAE=; b=PdrO1FhYUj4GlmYv5ToMSv132S
	4SRCiO0yDfkG+wl3MBYd8i17R7eleQpg44ss6kqCNPDfaHDwvA86t2jTBxx1xuOrxLTWDk5Mjypp9
	3idsF38KCcpHDQ9fuRFgGi4+GH6ELaEy9qreGFIJ0qV16ZkNbOgBoC9ZolQwn2+6wZK4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdIBW-005CGG-8j; Tue, 15 Dec 2026 03:22:34 +0100
Date: Tue, 15 Dec 2026 03:22:34 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: dormancygrace@gmail.com
Cc: sashiko-reviews@lists.linux.dev, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH RFC net-next v4 1/8] net: phy: add a driver for the
 MT7620 embedded PHYs
Message-ID: <27949000-4afd-4dd6-8ea2-b15aa857fabd@lunn.ch>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-1-a2e0513944e9@gmail.com>
 <sashiko-outbox-267295@kernel.org>
 <CAKb52UThG71yVm8Us3GFn0n8FzxUUhoQPCphEn_H84KNeYivww@mail.gmail.com>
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
In-Reply-To: <CAKb52UThG71yVm8Us3GFn0n8FzxUUhoQPCphEn_H84KNeYivww@mail.gmail.com>

On Sun, Dec 13, 2026 at 03:53:56PM -0800, dormancygrace@gmail.com wrote:
> Hi,
> 
> > Can a transient MDIO error in mt7620_ephy_init_shared() permanently
> > lock out all five MT7620 PHYs?
> 
> Yes, for the lifetime of the PHY package. In v4 the once flag is set
> before programming starts, and subsequent calls return the cached
> error.

But you want it to deadlock. Transient MDIO errors don't happen. If
they do, something is seriously broken. So you want it to be very
clear something bad has happened. You don't want to silently recovery,
or hide there is a problem. You want to know about it.

The LLM is wrong about this. Consider MDIO error as fatal.

   Andrew
