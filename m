Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745691;
	b=dPnyNAUx9n7VHO3CG9jNEo5RWH3PGoGniDvHsmCa/CQYnA6gsunmpED8q3qO/9BcHa9q
	 5TCoAZy5fWoWpKPNmfLmjvJjUZgz2ZqJmLoKp0vJydlIkYFUgDB+ucG9wZUrx0d0O8BT5
	 t+fHj9LbnUoKv8dHmEbclrG+MbiNSwNJsJzbxwli7II9U7uectjSgVlkd4PwLGdh2BA5z
	 /6xnRPOryIrIQFDfDXb13M/McQk6iY5ebiwY65Bsf0Ne1CN10yFKKB9dsslwb2hjPoes/
	 fDsYLOuTEvSr7jrkk3mjOwHKoAGdlkggPDlmA+vK4L5A/8EtltGD9UOLaaTXMQS27kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745691;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hb+EAHyub1rh2VcLBLV0L7AKiZCaDysRpafiNUa5u3E=;
	b=KLt5lR4PrgqqFVVhoL/TyjEkpLfPP/YL3HLTziprnsOclBaKyBmaDcrD+HfxYlo8ZdWL
	 A9Qvl8Qwod/hBY0WpYPP07fsmnOGJFeBDZfo0pDY0LKkJ91U468Z95oh4AxiJ4cAJzSDD
	 ATCGCj89ujinQWQY7L9XMbLAIqnfyk7DdO4+gRV19yZgRGboj+Ng5HnEj+6okYvQhBiHF
	 iNifGKw9CsPSYo65CVjKNqCLFKg1siVpCju9qILhvaNUxcBmb1fk89hXAMZOc7Xt5Mi9F
	 /eyMlzbd3GVFax08Z8j37YbqbmczrpqVoXUPiupzSYuKhAg0I07D1cSZYT3vAHR76sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiSlHI3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADE2606A31D;
	Tue,  8 Dec 2026 16:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiSlHI3T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71C401F0092B;
	Tue,  8 Dec 2026 16:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745691;
	bh=hb+EAHyub1rh2VcLBLV0L7AKiZCaDysRpafiNUa5u3E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UiSlHI3T6cmp7YY446loY4RSuH480I+9Whkoq1gxLjcfNvCgppywG65kveYuReUt3
	 CUwNzSPnBjJ2t2BmmcOMrEYb1e0PfjjtW64dfxyrTphIFEh40Xn2XwTbXGmHh56DeN
	 d+58O0MSxQOE5zmn8TkXPCJddDhSBll2uDZRgBmQppRtX0ltHNQUeSaM3OvZ0nKoxA
	 bihd37+FHr8jwYx6zEM2SKpl5ebUBrdVWb8O4nZIa+yI9yQxTSLhR2F164OHCFBEmh
	 rHj58lbYSmrkP+lkMAhk85ymTCnCM7fpUQkbn1J4/snCOARdFbZMi//t11ApzcBCHI
	 pOFjlAWYHm0Gw==
Date: Tue, 8 Dec 2026 10:01:29 -0600
From: Rob Herring <robh@kernel.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: sashiko-reviews@lists.linux.dev, Andrew Lunn <andrew+netdev@lunn.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: ethernet-controller:
 Allow a device-specific nvmem cell
Message-ID: <20261208160129.GA411475-robh@kernel.org>
References: <sashiko-outbox-245013@kernel.org>
 <20261202081227.6384-1-joseph@telaak.dev>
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
In-Reply-To: <20261202081227.6384-1-joseph@telaak.dev>

On Wed, Dec 02, 2026 at 03:12:27AM -0500, Joseph Telaak wrote:
> > For a fixed two-entry nvmem-cells property corresponding to the
> > nvmem-cell-names items list below, DT binding conventions prefer an items
> > list carrying a per-entry description rather than maxItems with a free-form
> > description that enumerates the entries and restates their optionality.
> 
> v3 will list the two cells under items, each with its description.
> 
> > Does defining nvmem-cell-names as a positional items tuple require index 0
> > to always be mac-address while leaving index 1 unconstrained across every
> > binding that inherits ethernet-controller.yaml?
> 
> Yes to both. A fixed order of names is how bindings usually list them,
> and on the SF19A2890 the MAC address and the delay calibration are in
> the same factory partition, so a board with only the calibration cell
> is not expected. A binding that needs that can allow it.
> 
> ethernet-controller.yaml cannot name the second cell, since the cell
> belongs to the device, so a binding that does not narrow
> nvmem-cell-names accepts any name there. The SF19A2890 binding narrows
> it to rgmii-delay. I don't see a way for a device binding to add a cell
> without loosening the common schema, but I'm happy to follow another
> approach if the DT maintainers prefer one.

I think the only solution is dropping nvmem-cells and nvmem-cell names 
from ethernet-controller.yaml and defining the properties in each user. 
We could just define the 1st entry has to be mac-address and require 
specific bindings to define the rest. But it is conceivable that someone 
wants to use nvmem-cells, but not have a "mac-address" entry. It is also 
impossible to enforce users to put constraints in that case.

Rob
