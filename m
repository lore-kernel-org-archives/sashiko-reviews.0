Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980342;
	b=Fj46+rJtBhLF8RQtStJXGnLmifzg4L2QfneJoyZt5rH+MVhbnyfriOjz5GFErhS1pdnw
	 nq4yaJUSaKGyKpyWOx4+F6x2KRes6zeEmVjZT6isdW04vmKqrp3xRgNG+wG/5+IUWbUO9
	 QkFG4RN9oxbS0C8ES/bvED43Nnt2QSTbw2OgYGg/SEO5JuJlFoFxhEN8wITIICYrTBhMQ
	 EFHd2HPS0eob2zHCsmPCyJUBRjpvSy9PSZxXrRl1dDfocyjBVvy31YpiOF8Ew3XOt7FE2
	 AFvQGV/GwJ1Li1hReRd0aR4aXUI0rkFgFdSfriyB1ssTLgdo16AkF8uf839cXtAfyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Q/F62fXMsrZIKbRoMzo4/Misajalfe2N6EwF9EjAXmo=;
	b=atIiC4X2rHFt4IGsOdn+tJF9jFlHKM4yOFm6huRc8+e+9QlybVAsLhpVYq5ALiUgHE30
	 N0qVfhjYiGKsPsXEm2C5h6L+YsXSOew6DnSEIJ+B2zwTtuU7o+P+V4xEBLgDs4Nmiy/X1
	 lf8I2rVuWcEC6c1brHfskdJhaoi2j//rbrisOIHDEXS1LAxkfu5ZwawSWBFK11cBzFX1g
	 1Mhdz3l1Iw04ICBv/yfrFIuZIiRkvG4PJdnqjecmvE80MjABFadcIDV+2eq+tMe5EH6+i
	 3S028ot/lh7MxFcjVR98M240D1EfAYgodI4SMPopXMDRje5+HVcOtBjKLCl14ORZdxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CbKELyqa;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B21606A33B
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 19:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B21606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CbKELyqa
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d86f5328so63094837b3.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 11:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980341; x=1796585141; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q/F62fXMsrZIKbRoMzo4/Misajalfe2N6EwF9EjAXmo=;
        b=CbKELyqa9In+PLAZDfBeOVUuNzmlxuyRq60qljkLpW9ptT5zV/Ku5CMUEM6ZRQuckH
         /ihlieMRS8ylqFwaemEbGKPP5EE4vHKmYhdeaKMPxnj0dQUf8FrNWFgE75dFq+PO5EDn
         Ypmre/5TGNjOjaHshRnkkRC3oa3AWpUQfjDww=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980341; x=1796585141;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/F62fXMsrZIKbRoMzo4/Misajalfe2N6EwF9EjAXmo=;
        b=xieGwPv8KQ3Aoone4X8ESkIk9tCWrDK8aYfKe9ZE7iJgStl/ev0SOizuR4dtuirN1Z
         ZkgCvws/v8VZXRYw7n4/ggAVpt1BnYu7/yMLLBQ9ooIpuKG3Y0q0ZCWUotyqkHD0+ONR
         h+7uktHbqsNhVk9f4LGHdOVCk9pIqb+T3SQ35Ye4hiHCb6jtXXVkJG+axWpU7tAgV2pZ
         3dQGwXK1ThUBQuEpijbS+/2J7wJv05TGQl/Oj+EW9Uh/QfBb2NvK9ax+PJMV4RTOuJly
         EzcWFFIODmlMpY7YPUpZwsPIWsUYRkdMNoU+lij+di8hV3Hs5pM2DLCKl5xUKj3kr0Pa
         Laow==
X-Gm-Message-State: APuU4Z9tP1Gb9cTNonqJ/dR5xrIj306KoNBNQBBIb23Do3JQJLpgkUS0
	YUHJ9zbyrovsSesH6q8pF4fZ/3okLOu240Ye0i39XD0a95VTVmDopdO6q6yo9Nw4KxYu59T9KsI
	ZfL5lDteSeKCVYvS6ng==
X-Gm-Gg: AZFdTZdCLmoU/4KCCXSdfAd3aQqL+/NeOReSJBIMErM3PEKNlzTowufRbB30kmH/hHX
	qoitZyULRr22Lb3T2r5kXVAVjXAgl1f3Tzk032vNUbBqUJFM/WLwhTE/Gn+ECWWYg/aO76d1S9Z
	m2K0CmKCaUhE4+BHLJDUO1Xm8ydcUBWBcIANRsNSBj7Ofxg9bhyLHdAEXc6MObhpX2naAh64RbJ
	ECM3mnLmdf9o8LdgrEWH70cacJpPimDiW4gJO/9dAIxkpjKYK8caLhznOqVFOcH03DfSuPEjW26
	Iw80NHDkzZlIJFhbTM9HbOnEVPBz5UU4DYT68d9OCH/o2J+PA3AbU4nA099bZ8kGQqX+tA/z5in
	a6IsRFXWgbeeOe/3yALlqoMaIgTi0Q/WdDqH9OUtiN2Vquoj7ZrhlhvY5keuaXmnWv0PIrHnRHq
	Qf06bLfDBL2mtKHZN8Gh23Zr1XyiGy+J6gy2ldRSwDVuDehBDXrDA9C4MRqhYciheKeGXIoNdRa
	UPFnvjJ1cNvvsy3/6GaAtzjXl9eskKqzxnOBFsZQgpD4mR1ZQ7kKjWxxJ7k2hM544f8ETjk5bLL
	EoKI3yqDIp/15vqfuIkffHuMzyF4ex1v3ZN+9Y7awlJ9PbWxNGbt5fWjHj8BfR/5L5ax1ChBlDE
	7I0QOjZxqTtIeRJ2wVOAJZFzAHP1WCjhGZ//KiozUCgPhfon15rb1jKgVAseNfEjsQExs0I+Bzo
	VzgI4w10+7LKwbRjIbG6AWCxoX7I4+U/WQzFHa3GeD3NBXaztDbXxlzEnEe35XXRhngskU2nS52
	vSQCmHfGBUI59hzBh15zmA=
X-Received: by 2002:a05:690c:6b81:b0:8b4:c71b:e4e5 with SMTP id 00721157ae682-8b52047231bmr141096947b3.25.1795980340735;
        Sun, 29 Nov 2026 11:25:40 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033c2d4sm118519497b3.36.2026.11.29.11.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:40 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:39 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Subject: Re: [PATCH v2 4/5] scsi: sd: Fix WRITE SAME(10) count truncation when
	the mode changes
In-Reply-To: <sashiko-outbox-238601@kernel.org>
References: <cover.1795842371.git.chris@chrisdown.name>
	<a1acc1de43d8ee89d64e345da817f7ac3585e86d.1795842371.git.chris@chrisdown.name>
	<sashiko-outbox-238601@kernel.org>
Message-ID: <awx8M6bldUhmQ2wm@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Can calling set_capacity_and_notify() in the grown path after
>queue_limits_commit_update() unlocks q->limits_lock race with a
>concurrent sd_revalidate_disk() or update the capacity after a failed
>limits commit?

Yes, that race is there. The disk has to shrink back while the first
revalidate is still running, and the first one then has to be held up
between dropping the lock and setting the capacity for as long as the
second one takes. I only hit it with a sleep added there, but it does
leave a disk with more than 2^32 blocks in writesame_10 mode until the
next revalidate, and a discard to the new blocks is sent with its LBA
truncated again.

In v3 I'll set a grown capacity under the limits lock, so that it's
always the one the current modes were picked for.

>In addition, because err is checked after set_capacity_and_notify(), a
>failed queue_limits_commit_update() still publishes the new capacity while
>leaving the old queue limits in place and skipping
>sd_zbc_revalidate_zones().

That isn't new. sd_revalidate_disk() already called
set_capacity_and_notify() before the commit and only looked at err
afterwards, so I'll leave that as it is in this series.

Chris
