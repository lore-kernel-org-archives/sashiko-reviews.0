Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121905;
	b=Xt+z1nj4yRly8NlUYIFhQy+YYzAv6zobPHnw1WNK9E0SvflrYoj2OqLJIseKvbG5wHhm
	 U48Tp7rp31YOuuIZ/KFDZ6ScQwzhabkxzxOmzVdRyV1X7BTlbHSWn3wBwezrQoIAzVnZF
	 +ly7ZGDBSgU/3gSuDTtahr3PhgMYfrOcCkRaVERAIDicpLWJYpUpdegWnBTIjOIwi6FcN
	 JXFuAKs5i5kisG1LqFSCADF56Bptnf16dMWoHMMsCbZeAU0oNLDpcPJT+NuRsNDeYBbYN
	 amBc9I7peM9krr9wYiB5S0dQmKpREy3DbpM2NSTT1xXWYSqRtB83/9B4U/xL7HkGqXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nsG4XXpe9IEDZiJkr5vYsvJiBK4Twk2c66ANKLTVmkY=;
	b=sY3bKexlGWgFsTtNAHZESKdHXp8LfB388J9zIs3rxbxLwr4Gv/iseZrurqdX8bFuTOZl
	 5kD5+MRCLLTDV1miKuyWW+D+Zh9jcIoar7O6MvVHr2BCV7AlOHoKKBuF0c6/CGGLjRBam
	 FlegdhXVyl4Ra+1BjD4d4Nt4n48rohr8jehIVB7OhTtTkJ1DFF42q1vusSmQkxbZItGK2
	 iVusPFDOVGPSfhlwRcRy+SkvzJRmYpEarkg3YU82AgA7sm51cD6JyXO/DioS5Panc9zt/
	 q2OZAj9mQz+fQcXw0vbcIGTvI5xnl6t4n5DZK5wxu2ispPzcngLWrbvQwEF8mE2H8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgAot8uC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06671606A325;
	Tue,  1 Dec 2026 10:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgAot8uC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0E51F000C1;
	Tue,  1 Dec 2026 10:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121904;
	bh=nsG4XXpe9IEDZiJkr5vYsvJiBK4Twk2c66ANKLTVmkY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TgAot8uCfymQfbYTnxJcwao8bHYouN+E+zye5lM9I3BG6h2JdvaT6q1FjDu9icpq6
	 dQJ6KY2YA2wGNP+WK9rMySSGIw/AQ7IhwrVd1wFQeZGxe2IIEqj+tAmvKuFUibcq/S
	 OIRGwsexucI7SEN+rm/+a9l+3eWsypIAdGCxWVgD3tNgHPdiA9jFByt7l3Ksf+e+xf
	 OAFWQfOfE/uit7b7oJ3ViYZA1f8yvGYSNOhkaRtvW49X2rlNX+nRvAQiH075QZ231Z
	 +JRMDINJBeWkX6bfiXfYWeoNP26EVccPV2LQgCQUty2XhL6MPWHCgTWUVLsstq7h8X
	 H29qf1GA+vVwg==
Date: Tue, 1 Dec 2026 10:45:01 +0000
From: Lee Jones <lee@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Peng Fan <peng.fan@linux.dev>, mfd@lists.linux.dev
Subject: Re: [PATCH 2/2] mfd: Convert to subsys_i2c_driver()
Message-ID: <20261201104501.GG90630@joneslee-mac.roam.internal>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <20261201-add-i2c-subsys-mfd-v1-2-e7b1db408abf@nxp.com>
 <sashiko-outbox-243011@kernel.org>
 <20261201104432.GF90630@joneslee-mac.roam.internal>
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
In-Reply-To: <20261201104432.GF90630@joneslee-mac.roam.internal>

On Tue, 01 Dec 2026, Lee Jones wrote:

> On Tue, 01 Dec 2026, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] mfd: exit-less drivers converted to subsys_i2c_driver()
> 
> Please review, explain or fix the Sashiko review(s).
> 
> If this is a set, this request includes the other patches too.

Also, you should include the authors / heavy contributors as well.

-- 
Lee Jones
