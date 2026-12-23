Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045065;
	b=WQNxJ6EM4nrKzvhcjWKJNE5RbL7F/0jh172MN9+QZWy5+24TtpX/3iw0iVPKikwe2qBU
	 cIteG/61Du7yprcBVVYcQhyfP+Rgb7lkHSpEJpl234JsZq7V4ssezyeUg/NC8ieaZeRYB
	 8eFH9K7tRSw6qF1EB8HcK3Lj9c3ts2CG29eimy/vZeMTkEv+9ByA0e3oOvX3uDly7jgGt
	 hdG1ndvod8Nt+Gs0pqPOFfXDn4+piXiLbaflu3NwFW3xh+hCQQeTpyO2NXWgdfSFznnty
	 9eJQwcVhMluDoiPH0iSvK/BxZ00uolmv9p8wf8rMTIq5V/rmetHtGHPnjq2yEGJYq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045065;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=g8cm+cvaSkwivZ9lS77wU9rtXvEjjLUF/BoW0X52U50=;
	b=3TRTruU9dAeYhR2lmq+Vrgi3CvJME3FNaWrj4ROUIib5zjg9iEbrSjO6U/vQtcLLJkJ9
	 hXRyVBg/j5TiCKYZHmTxu05EpsFst26AGeKuIYaUv3HqULvbdRVQT5wDoEBCMaaL8LZyS
	 vcQ51LJX/LEf5fJ1o8d5QO58G9oVQ0DLXO2OHNDEz8tcUXLjpsK/lGoueIjEy3e8+6QdC
	 WCq27Kp5MNox0X0/SC3THAB3wSYvgbYGEugzcKsI13B/5+AayuegI2J2ShEw55PPEy5AN
	 8qe37zkyIynH8e8xH1OsESgnRprWs2958F7WfBZS8RWwVxxyjgR1N0D/q9Mulr1IWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFCqtoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEC3606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 16:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFCqtoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06B81F000D9;
	Wed, 23 Dec 2026 16:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045065;
	bh=g8cm+cvaSkwivZ9lS77wU9rtXvEjjLUF/BoW0X52U50=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EpFCqtohdqClgKbMw/BXt6HgbWOw1HaCme+PqmhegAHbLIP/9xI9pmXSHNJZNGqg5
	 xgtV9uFCWlEGD7o9+9azWmFSVtM70PuED8b/ctmVP+TkB7nP1rIz0dLgtO3GvMDMW2
	 SnVBcraKdKp4v0CYvJ2sMSAj5c/ptAv+YCCIh0Dat7eQcQF0H3d//ASbPzygNfiy15
	 Jn636AhGiSGXI4cPX7Tj6wPJGpArc2VoRgCSjUSxhLoHAInmXCHN7R5NRzWtH8XsqO
	 IxnNFmsb5Aaien5wIXnhGp8IhPsw9Dj+l1DZMXzRM7PLcfBLzSRM4Ikswao+JQoQte
	 6wFPRkDUeKIIw==
Date: Wed, 23 Dec 2026 22:27:38 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Suyuan Wang <shyckless@gmail.com>, linux-phy@lists.infradead.org, 
	vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH] phy: xgene: Use devm_clk_get() for the optional clock
Message-ID: <ayv9eDwFw8tcBOII@debian>
References: <20261207-xgene-phy-v1-1-1ebfb7eedc49@gmail.com>
 <sashiko-outbox-254620@kernel.org>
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
In-Reply-To: <sashiko-outbox-254620@kernel.org>

On Mon, Dec 07, 2026 at 05:35:40PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: xgene: clk_put() on enabled clock due to unbalanced
>   clk_prepare_enable()

Seems valid.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
