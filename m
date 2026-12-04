Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394235;
	b=UTEwTFf9z4gzi5jNKiOv51GYRtvWQLaW8+IqM/pP17k/xMXVEdC6EzA7PhffUgAR9j6w
	 kCScNCTyoUM2OuzBCuFp1SCCIhgrZW//WGTwyM1KI5M9OEhCgWJ9hvv2+xhq9s22TUQIN
	 tCAiYsqKBvuiDAG1QY7NGqU1mO1z7BpHIqnADcXOqK+2ufTneb0ycxj4vDS0IgfD2caav
	 TA3W7MSDM9KixVdQk/LaqdN4SKzbRYpsicOq9NOjV5n0o6X0UfceCTM9n6kq9T0v0t1AE
	 48Z1dRWZbi2kQk2SPljciTOcgeuW6PE5q3w5gNdv3N4pgHFZaSus0FyyJm+p52tZ4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
	b=oUpZOo2CHP2hdSHZd1R+6++CGsgTGA9m0F6b8SDE4DryvMoW+wJYOLWAgirbU70elBYT
	 fMhc51PFWGZ+ZJGSCNHQgePJnu/YnScRg8m/oiSLlXi+bnt4n8fK4Qk8wgLaLfZxm3vQt
	 PF9mf0+SvUAqc3JMR9Vsdk6JDUwiRUGbNYb35w343Hogu30MNIpXJAFblq6jYKbUPDQ14
	 cILMmcUBRUEQ9aLdduRyINh6Tr8ByenY6MtfGVoDoUvmlcXYUFnTDKw1Qcu4LvxRkMyCp
	 X2Z+mQeHIMBKvUv+1DURx0ZkrjTQlaPXj4AmQNZDCiScp9gKHHywai7aOxNlnp+Q6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=N8nfSVJJ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20E4606A33A
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 14:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20E4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=N8nfSVJJ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1469877f8f.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 06:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796394233; x=1796999033; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
        b=N8nfSVJJDD4dVUpqhsvdisTr2206oNpRjs7zpNxGFAsyeHGzDnKHWn06DWZizqi5hr
         0SB/QtHZmpI8u5NCaPEylGNa8/LVea+ljmr4NsKs2XIvfwO61vSy8D6Y60VEH7ohHZQo
         0r9f+ej39VSb4hibz4wLTkGL+oBVlZ8BQnYg/DAwMjhAwnbOgkS5SvAPUnt5gZ/2WsBS
         AAHXgqFa7oiovHi3KHEl7D3EM96pv8RGiHQENNZobekfmK0NSZUvHoqUIc3HqrLUpb8D
         YQiPYlmHz8p82yHgtqeWUVlsVTnk+G/3djGxdpChWSzJYTRVUzi+EKxma2Cvk/rbHQVn
         a5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
        b=M7XuGmeWbf9/XY5jDKczN0s3qKJtUlFd9fQCqW5et8GQFD6xIga95GagF0Xx4i6z/E
         OIkKPX4cMHxtcQgQygfEljCOChI7mgXqYFZlYQ+V3QkycfT6Qaxsd2tZFtBVrsSuK4sa
         flEQnjykD+aaqBxflVcJapxSgJ3G5KJCqfF2drFL1w0jXGA/xmqzA8EF08YnyIRa3FHE
         mQFYSxEvOoAlOjEmCAx2kvjTjE7a2WklJphQCTP1FUup0G1BIlaXOI2BSGuE6dUG3HIl
         cUoIcE0rRP5UsEPPKdZXUYv3Bnt29oLZH9Ud7MNOUP1HgfhaFXGu5qquTehVinLkdJl/
         9DwQ==
X-Gm-Message-State: APuU4Z+li6kyv8j727+uWkqZtdCIfEil4PGwo0qwg5rZF1ZjOvgf45Bu
	MRWjWDKQDPX5g9z/hfKCUaMbZDcbAwKP3P6Y/CKHQi86LMmFK/T376IihFHKC2pQoq0ulsjtf8r
	oevIXa5wfu55f
X-Gm-Gg: AZFdTZdUbPfUy91tqlasr62hmTeVsdPPFN58cRtewF/ktIztR3Zxfsq1yH0os9Banjn
	GpMlURXl9shUjtxZziJY3NR+DLmnU2It37jnWLgNmY5439IK1AbB4OWrDrfW4hu6ctjFrfMttwp
	Mo8dEZpTTE8CnimtK2fp99Z5YYSZnrtcY1A/jTYUwxpMF42V/fOE8CzZVYESvD+G5nMAph6In12
	Kfy6kQJy1mWFS9VjDVHyTKHKtflK3JFKagdUGAnShYfnHEnFWPRW+B8rTsC72N2BKkMLpv3Zrep
	TXh62X925+Tx1qymlwxBBbSImpBlvcGuay5oDu+P54fba6/YYtMz0rS5DsfysGpKAWE0/P16KNY
	d14Xh2Zh4cXpQaoggB0m0Y1IMXWgHyIZOxLG3rAHFXE/zo2LDWHIhkaDqHsjXR6XQ9nkdZEk+YF
	lq/nE2pVEyF5aMbwilBM14BZZZPdLPSlyCaoIkCyZzgdSWweFNPq7mWLfKjTX8XwfEhu+XrL9FY
	2we2QaOqbmDJ1An10gKTrv7NxzwORa6Apfe1N+JBKw/UyQX447PvVXCmnjcdbGLNNXrLS7z3NDA
	0GmLx49YXpDZQ1VuoQ==
X-Received: by 2002:a05:600c:3b19:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bbe1a07a7dmr136306105e9.17.1796394233111;
        Fri, 04 Dec 2026 06:23:53 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm5950141f8f.59.2026.12.04.06.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Date: Fri, 4 Dec 2026 17:23:49 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v4 8/9] KVM: arm64: nv: Re-inject a stored SError after
 the exit is handled
Message-ID: <axLM9R_R3wr70kL8@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-8-523921511673@pereq.eu>
 <sashiko-outbox-249495@kernel.org>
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
In-Reply-To: <sashiko-outbox-249495@kernel.org>

On Fri, Dec 04, 2026 at 09:22:06AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: premature SError flush on aborted KVM_RUN entry
> --

Sashiko makes a good point here.  I'm going to fix this one and the
selftest.  The earlier ones are low priority and the fix is bigger than
what I'm addressing in this patch series so I'm going to leave those as-is.

regards,
dan carpenter


