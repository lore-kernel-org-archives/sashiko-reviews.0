Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420239;
	b=eDfUXdUmOjqfgUwYmrcwoTTLT2/Enx6HIMf5wFhLPPIhpc1dwaHdSrvF9tgHgLzM+ry8
	 A03nAO70KgjpRizfkJCNNhTJGgoufGjj7P/aUHk4aYRtt1Im2sQ6fkVo6liLnPb+r1HoX
	 12LuWlxrtSYygGyEjdiMARRZQuY7wZKgMogQWDV+3AYEiPip9f6x5tQN7AqGJAlrTt/O+
	 uzR5flRoK2owas2/S6bJclL4RRBXg5Bk4Yk6peYXxqZYN3nHPAb48VNjEMSEd5mE9RoAT
	 PuWBGgbgYgZuUMWelcifWZOSRLozx58nkMX7FciW9pE922fQP7qoON8lk1o1c9kOovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=erenZsZKiYyV0zrGTtgVDJDnXHGmOKjmGg2wl9fA4RY=;
	b=YmFGD3MmwDeRaAYSnw81nhXjynTm+ZaimhaLWypT7cc4Iyiuf9bHVTM4QoIYJfQAisKw
	 1eok5Ue9rrqHd96OhjUXdrH1ZorfbFRrGyV43RQHLk20CKzjRxpv3aUNkQAs6y+c6s2NO
	 ran7UGrNCh5Auh+uIwEkpCO34YFUVkPcZ4XJgRp5WNjoDQTebbjWLsJiz6+jXzVd/+IyL
	 WWZ0KVQRlsy//8DSlo8FxZxyfWUJzs9W6/Dyci0ikP6hDKkqViF2h6w5OLa07+SRxocQT
	 CAZYlrAAiiVykLy8Rq/C3Sy8GtSilt70drId6POYh/NH49CSY8ZU0lVJU2s8oTlMFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FYpo3YN4;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15BD606A322
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FYpo3YN4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso967822f8f.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 03:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797420237; x=1798025037; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erenZsZKiYyV0zrGTtgVDJDnXHGmOKjmGg2wl9fA4RY=;
        b=FYpo3YN4fAezoIuJ9PcH/0VLCQpgM2rG7Ql/6+DJvI90mp9dd4+T9tctEZcbOEr5Uv
         yc5G5jJAz/4b7kpbXBDJzZnuy5tZIEhU8lfk0pFYDQ+d5ErafBxTQLcvdXOBW2iRY8S0
         L4/BsloMa0GkngXJcVXrQZxWXDo6lcljZ3lyn+J6IivxvE+FnhmC94UzujTurdSVQ98T
         TWUe7Ej3Qr6K6JKX9UMacV/bkNASJtAhb3WmdkdIp3t+MCmyfl/jTjsgAcJzMv/ztG8Z
         nLiJheWqC1+lvhNsudoF2MjYQMy31d1GgkdM9d0dWZp66zCIABANz9Xi8XhRmvh0iaqQ
         ubwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420237; x=1798025037;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erenZsZKiYyV0zrGTtgVDJDnXHGmOKjmGg2wl9fA4RY=;
        b=N1lvWHFNgy3ilTlXN1KcEZKoqaFc+y2wchAmBnV53ON7euJJzRbCs6d9MXuUxp1boB
         gk2XyWx8dmsuY711DfVAR5AiGPp1PXdfM5v+YgpZJAEoh60pyXB+ODiAyhPLfoi2busc
         62TMZFd6aGICVq/DlZNnNFkB+1hWGEFK7geBHkZ3FT4ydL3utEUufhny/PtnkcgeTxYA
         gYoqvdVhRUh+oxPoJ8QPxdFA/ioxHpwNvj8yn77XoIJgUeLD+bM/0IFDK/l784eSIT84
         3RtfinlfBd47zvnG7n9y5izN004sYBUtsOz8Zq8jNWKnCgly4abPI49hkgLEF6eob47o
         vYdA==
X-Gm-Message-State: AB4q+uF3GxCDJF3kr5w/NYkZC9q/MUMntmVZ6AV7CqH3Y9Ljxm+hTm9I
	X+w474oLbtkNt2+w/4InUSoOSS36R0f3s78+MYX798rl4Jv2Sbisa/mpig3kcEzWUztVgxCWLyI
	hO/FDOCA=
X-Gm-Gg: AZFdTZeXYdGDeYef5hdeRnHaa5h80JwLX31oORNiyAxaO3rmrD3TQKbNksOB1r/f+Et
	qG5TEdWEmoDPK0wtY65ILZqrLmET/FEM43/1U/8OTm90C2t7G0MBNDDfClBMLBeJrF9nYixv0zv
	8CcYyosuNFnWu2dDMOfT/1jiEPiwcstboKFRSlH/ILBZMxE9F7ALH7OVYYkyEz8o/ezZBFqnaX6
	zVEVHbWE+NSdOUcVtueSl9ebWHne9l5h0OBwEwzPeOBYNjtii/VsFGer4xk49APCc+wrLEn24S2
	1r/WOqAeDuKLhItyb1KmFj8KZmmZ8tM3Gcp8ZsyCvPG2V1pw5poUsENt45FQpuhXkN4YGl9mHSG
	Qizj9E55jmC2MTVSEtUQKRT0+A15sAGXnAD5sK7rCIWmNXPnhhAvQPlCi6EH5gJcGyIVd8d9B0V
	y1JC+wYHRQtx4P7ulQDMWShV48CsPSJLVhRcBFIh6XNmxib3ZmI4ibvKGi0zXiYuuv1SapLgECr
	cYahcAlauLJS3xfIDi0FmM/XK6PnrgqGRtApOIMtLcRAex9jMl35PgCWY1QCSJ9xH4Ve8Qho5jl
	BKyow/68zfyU3GTZORzmA6A54Do2galEZdZIR9spFg==
X-Received: by 2002:a05:6000:2c09:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ea5e2d9205mr5050003f8f.57.1797420236940;
        Wed, 16 Dec 2026 03:23:56 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm5028517f8f.35.2026.12.16.03.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:23:56 -0800 (PST)
Date: Wed, 16 Dec 2026 14:23:52 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v2 2/4] KVM: arm64: vgic-v2: Check VGIC model in
 __vgic_v2_perform_cpuif_access()
Message-ID: <ayJ0yHJ2ly0htj3u@stanley.mountain>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
 <20261216-vgic-v2-proxy-v2-2-2f9b7b54a699@pereq.eu>
 <sashiko-outbox-272711@kernel.org>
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
In-Reply-To: <sashiko-outbox-272711@kernel.org>

On Wed, Dec 16, 2026 at 10:09:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: inaccurate commit message and stale Fixes/stable
>   tags
> --

So far as I know the commit message is correct.  :P  The Fixes tag is
correct.  I added the stable CC because it just felt like the right
thing to keep patch 1 and 2 together but it's fine to drop that.  I
don't feel strongly about it either way.

regards,
dan carpenter

