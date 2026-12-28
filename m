Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484898;
	b=Bv6BjMUWdKXHTDSPfYFYmraCcFhxaugWr1/NoXvUOV+VYs3C+mXqGm/PKXzc+CYmlpm3
	 cU5bWr1Nfx1raOquSYHfWrUPHOWFTVKWz36dav0Cc8qs7I43iCbQay9Kw7k6+/UCJqB42
	 sHATRZ6E32tez3Qe3Ao9PyGE5qRvYv9tKGYp0fXR9YTJumaqjvXbFpDW3GXJ4eNeW5PIz
	 vIaivZ3Hiz3cer0NYHONUtf6bUukTU9MYfSjU0Na/V3fRskzEp8Isufh2ATkSm6+IfdJy
	 e2KDG7tHFX44HD6bgbzvxx4M6Wp5KEltKvSyCdTeosP27eWtnf8f1awK3v2IXZ3s1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=OmS+supGx8BgON31InfRxlSFw+DCMcoOhcI8TgM/IFM=;
	b=nmhaM20Aav/JxBtDGWoxF0qweq+SrnOtCQwosgQYd4a7sCN7esKe65XPFOjhhIHnMhau
	 R6yKnd2lTy4i2OBZWND12OcDAQBfOiwbbWuPvHDtUpBqd3M0JiEMj6+eQCTeMvkocwSjI
	 Qs4iKtD9Nu1+qYEpCtgCUFIL5ojZv7jPx3I2A0VNfpXaUgj0PKW4CQl3nnhNQmxAc9gxa
	 ik7JV2BOydG4tPP49prYlDAUwPsqxfPPrmgpqn/sKN8QMW94JHgMzPWW3hSpPyhJQoVmc
	 5LLwNF5WWtqunL3lCohBsdblTqIvzEK/ml6BTAI5p5h8pXpsICIv1F7AUm0g+O6mWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=R0kOczOY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF509606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 19:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF509606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=R0kOczOY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so7389433eec.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 11:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798484897; x=1799089697; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmS+supGx8BgON31InfRxlSFw+DCMcoOhcI8TgM/IFM=;
        b=R0kOczOY3GczodAC1MBonWf2S9OtAQp+L5YBO44tvmS9Ihs0ZMtnsE75sYesi4MCNI
         dvMMJvrO67WjKlhw4XzObpJwWJe7nHGCLpsmhFZimUwi98ouu5c2OpzxUdU5pN4ylFSW
         EFlGB0ty4y/+qXgw4ars0qwNPp84Ui1Myx8zR0v7FMNOc0Zo0m9kiZ3c52p2+jzdIk6o
         2YEvw36BlcwypyaOEjpkVT+TxXGP7lRitHTaQl4B4k5tIjEIpirfWsU8/wdN5pFFXikN
         xG8LXJkCsLp+Sllg+vvnyMdQ/ZY3YN/PvOc55OaIsH58ch/7gfZD/StZ06ijEzGGJzTA
         fDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484897; x=1799089697;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OmS+supGx8BgON31InfRxlSFw+DCMcoOhcI8TgM/IFM=;
        b=1QfmVL/a4ut8xyjvnQwsJbYu56pAJhCXbLrn6WDQtYT7OrsvT8hZHqFKKOGXm0Vcd3
         PMGKzJG4VZyB+zvYRHNu98co3OtIVUAVdGUxBLdgYCd8d8APDX+m2AYAKh9GCoL0W0PJ
         6SPOQ2+PcduULnJE48yNhhN44zPA+pn9QsnCr/UrXP6FwwzbQvV73I7+aZF/Rt7zV407
         QscYN+zrUxyr/AuBfsQXi/ByeFfItFZaxxxugqd38Gh7IfYdKJxvb1BDR/seLYwI1uoV
         z+BOHKk45jBj4QYU6xvMyuhyQgil/BapsMzRBCIktpA6bVgsYCpAh+gIt+AWKEQ8l9wE
         KmHw==
X-Gm-Message-State: AB4q+uFrK7LS20Q5kpbhye3K8K3PComUmjzlIFoAeBVW0+NjZAkNhEon
	Z/IRCKD/4xzcTQ/yqdmTCK84A8xLF6xJLHf23+HX1CUEXnWKi0yR3AuazmB+c59xx3FYcUH79FK
	oumYMz5f9ppLPwykep+h+EHDElfEKZQxEcs9OAv6AbB1YlAs5UNVtBpze3k39iJz+mfrRLl/HVY
	1y5HU4halVs2w/1SEH5vc0TJgYgRZVFhsHytN33cUHWTat1ROcICMOPLxtDtCJ
X-Gm-Gg: AZFdTZdJUYHmTFKP/2YuEnmEAu2u3oIfu3U0FxwuqVXub5NLgQB9zr++E4khwW/6NAG
	bEqQ6ykGhFPwkkrR5weKdqMOTugiCG6jJHU7wdAXzKml2PmfslerhL4xpZQcE4TN28H3LE6LIlB
	7BUB/bCHtR3Ib0ad5CliCdwYsIEmcVlMsQ8oxZmscezzCdaG+VL9MoQbHM8loCsIOM74tNSpTNX
	eArJpO5SP8IgR2Qi0pF7Up62AbBLlZJj7TfqmCMPR1SL6lW4lfo2WwY4cQRuDGLa7WdGtpQEiIe
	mdshOAlXdi7Z87bJbdRnMhM5cpBHu8xzlQVIT4wb4cHtLThZpMWIdBPh2tXP0NwUiS6NDS/im+Y
	HpO5/nZh8R/66uDB0Yiqf5X6H3fh7KV5t0NmZlGwo0/lpFgilEgy3KlSsWoHPxYGnAg32TTDSMo
	0DI3QNuH1cXuuSrMOf5zVWVm2de8N+3bGPJuTkOZ+dqhUX+/V3k7FKzfD9/ZKPIgby/j45PHl9U
	RdyblrXgu3JoMJ7URku5x7HCsfTDkC+ulS9p4ekBS4ZiXRkCwlY9FwVEXJSfVy7++kBYnwjfG0V
	Y7jZhL9vu2aUgIaIeVbsdMyZqEmW9ZqiJSL2ni8AK0UG7I2hD5P4si9SV1GWu/EKc07DRIo=
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr30165478eec.32.1798484896471;
        Mon, 28 Dec 2026 11:08:16 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm54887780eec.12.2026.12.28.11.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:08:15 -0800 (PST)
Date: Mon, 28 Dec 2026 11:08:14 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 01/17] nvmet: Rapid Path Failure Recovery set
 controller identify fields
Message-ID: <20261228190814.GA1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-2-mkhalfella@purestorage.com>
 <sashiko-outbox-286856@kernel.org>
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
In-Reply-To: <sashiko-outbox-286856@kernel.org>

On Thu 2026-12-24 04:24:06 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn race with
>   nvmet_start_ctrl()
> - [Low] nvmet: sparse bitwise type mismatch in chained assignment to
>   id->cirn
> --
> 
> commit 2833076d25a5fa2d767cd99e38ea1dcbc5ec642a
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Rapid Path Failure Recovery set controller identify fields
> 
> This commit adds the CIU, CIRN, and CCRL fields defined by TP8028 to
> struct nvme_id_ctrl, initializes and updates ciu and cirn on
> non-discovery controllers, and reports them in Identify Controller
> responses while zeroing them for passthru controllers.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index f12d830986446..5710ae53eb83a 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> > @@ -702,6 +702,11 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
> >  	id->mdts = nvmet_ctrl_mdts(req);
> >  	id->cntlid = cpu_to_le16(ctrl->cntlid);
> >  	id->ver = cpu_to_le32(ctrl->subsys->ver);
> > +	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
> > +		id->ciu = ctrl->ciu;
> > +		id->cirn = cpu_to_le64(ctrl->cirn);
> > +		id->ccrl = NVMF_CCR_LIMIT;
> > +	}
> 
> [Severity: Medium]
> Can these unlocked reads of ctrl->ciu and ctrl->cirn race with
> nvmet_start_ctrl()?
> 
> nvmet_start_ctrl() updates both fields under ctrl->lock, while
> nvmet_execute_identify_ctrl() reads them unlocked.  On transports that
> run admin commands on parallel workers (such as nvme-loop on nvmet_wq),
> an in-flight Identify Controller can overlap with a controller restart:
> 
> CPU0                              CPU1
> nvmet_execute_identify_ctrl()
>   id->ciu = ctrl->ciu;
>                                   nvmet_update_cc()
>                                     mutex_lock(&ctrl->lock)
>                                     nvmet_clear_ctrl()
>                                     ...
>                                     nvmet_start_ctrl()
>                                       ctrl->ciu = ...;
>                                       ctrl->cirn = get_random_u64() ? : 1;
>                                     mutex_unlock(&ctrl->lock)
>   id->cirn = cpu_to_le64(ctrl->cirn);  <-- data race / mismatched pair
> 
> Besides being a data race (with possible 64-bit tearing of ctrl->cirn
> on 32-bit architectures), this can return a mismatched (ciu, cirn) pair
> and cause a later Cross-Controller Reset to fail controller matching.
> Taking ctrl->lock around the reads avoids this.

This is race condition needs an Identify Controller command to be
executing while the host toggles CC.EN. That is a controller reset and
commands outstanding across it are aborted. The host must not rely on
that identify data. The linux host reads Identify Controller after
enabling the controller and waiting for CSTS.RDY, and does not issue
admin commands concurrently. nvmet not tearing down the queues on CC.EN
clear (the XXX in nvmet_clear_ctrl()) is a pre-existing limitation, not
something this series changes.

Fixing this by taking ctrl->lock is the easy thing to do. However, I do
not think this is the right thing to do.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
> > index f1a95e2955830..9f5d0e7284122 100644
> > --- a/drivers/nvme/target/passthru.c
> > +++ b/drivers/nvme/target/passthru.c
> > @@ -106,6 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
> >  		goto out_free;
> >  
> >  	id->cntlid = cpu_to_le16(ctrl->cntlid);
> > +	id->cirn = id->ciu = id->ccrl = 0;
> >  	id->ver = cpu_to_le32(ctrl->subsys->ver);
> 
> [Severity: Low]
> Does this chained assignment trigger a sparse bitwise type mismatch on
> id->cirn?
> 
> id->ciu and id->ccrl are __u8 while id->cirn is __le64, so this
> right-associative chain assigns a non-constant __u8 expression to __le64
> instead of literal 0 and triggers a sparse warning under C=1 builds.
> Assigning each field separately keeps it sparse-clean.

drivers/nvme/target/passthru.c:109:39: warning: incorrect type in assignment (different base types)
drivers/nvme/target/passthru.c:109:39:    expected unsigned char [usertype] ccrl
drivers/nvme/target/passthru.c:109:39:    got restricted __le16 [usertype] cqt

--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -106,7 +106,9 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
                goto out_free;

        id->cntlid = cpu_to_le16(ctrl->cntlid);
-       id->cirn = id->ciu = id->ccrl = 0;
+       id->cirn = 0;
+       id->ciu = 0;
+       id->ccrl = 0;
        id->ver = cpu_to_le32(ctrl->subsys->ver);

        /*

Yep. The tool complains about it. I changed it to individual
assignments.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=1
