Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798859703;
	b=ked1ASo8Vp6NSACAGjoEg++KCUlMr7XmMuQJsrzO40KypusRwN3L2ask/PKS0qRB9kQG
	 Jz0+2u6oeHG7QbXMRk9h8S5is7v23A6PipfV4lTYr/2fGq4MilsDTJ/5N3pM1bWN1HEoe
	 lDYm5iVuMYbFA97KaFEmX+P1NNBcT3kgtEmKiK+WSsDXUjA5bONomj6L5gmlzzKamFoFz
	 nWIFSJDZxpPaONa4vWeidltYTUBVzY92NlHPqy0DJ/38Ed9Fm1zHIYNrGieCqbR97OV0d
	 Go3ddXoQ657ovd4/IkkZWqDiMNOZdbYilsfuMCE/sjGcateXICDYQIR2QqVq9XPkm6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=sjckKpEYDwbvuQMPr56k6aLB2yVYHGt/vcZIYwO1ioM=;
	b=voO2zFftRIjdILL0PDSXb3Kc3E/il6n6PhAr8taGsK0dwj9mFzMrk7eufPVGyVk9BzYN
	 FECAQjOEvX1KiPo3I6IzVMwQ64PgC/Xtr+/Lts63b/EdxgWw5xWGRWa4wMoiYEgbYeMa4
	 dLvizwucTfq9DE0mhqNs2wTvngwX0XyafNVT9uwpmnFMY6s8LgUhPZ+2+G2z1KUea3cgu
	 pBRr1mFC9NK++Lq26D/V/5+DWv27/2+Y2hJOi7R3MhPx1AU8YK9WkCmhVJnlhEezMDNHB
	 ZjOM+PsHFXKYG/UrO3Xf6Q6H5HP9x0ErYlOEpTwkkYLFGXK8sTmT8rGxNK2zy59cciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Wax4qdoU;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39483606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 03:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39483606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Wax4qdoU
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so6846080c88.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 19:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798859701; x=1799464501; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjckKpEYDwbvuQMPr56k6aLB2yVYHGt/vcZIYwO1ioM=;
        b=Wax4qdoU3ecZYqImUDA9fIn0u5+zXyDW9pdDVrr32w99PgHVVjdiLks3Gp9DrSjJeA
         SiYbW0eObyDKhfxlLf0a0dex1kkghiMjjqCTO1V17ghu4SrzLExInukoStDJanYjOeUP
         k3T4FGvovdZbot+LwrdyQprtVYGlLSTcVFk5urTzozzI3Yi79lM1fKS7sUrP8B9QQo/c
         FzRTzgFNgyo4UZlXRsI6aIlYZK8lQ4dvMAbxmJ4Mrry0wlgyVAleGu+ZYYMGOInQx3aI
         QZnBS3GzPp3Gf+QeOKNm3/e7bb/oE8LqWUdIVhfBFhC+LBFS8dV2JIiw7x1iZV6Kg9jR
         uxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798859701; x=1799464501;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sjckKpEYDwbvuQMPr56k6aLB2yVYHGt/vcZIYwO1ioM=;
        b=KU1UCfGbanCgxJmya1ldQIRi91yCY0+jLocliZvMqC2BmL0dfkNXp40897QUXDZlvt
         URMkWwA9/8MTnHfQoxT7eY7WZpc7FfCkrs2E4ZQHuWO2inArbJXXCGBD4ZTKnDwdolE9
         vbcHmIJnUiKCe8XOLCqzFTGZV8ctZvMDz3CrIZBuI/xEtI1khi4fuQWOWXJ1CxUOJOFh
         +3Uddo/B7LRhE9Makky5kIAg4QZPVrjQxGlXjMBqUORe7jQNrcCyLzwnplammuFpiKjC
         qsqXtFLyqR7WFqm4KUY2eND0oVO8ERZZgYF4T08NNYj308Lr/OPOUd+5vEpqxjoV89a9
         6Fyw==
X-Gm-Message-State: AB4q+uHkg7Woi9SXkk14VTtsnQP8ESokSs8FcZ22FJUAoRKdRpd8hOOI
	YVC2WE8IYefgeKX83YrELgfr93JTrWDFuaRWEErFTkDhWA07J3Hgbt9dj3aBBgQFmIwI2j106IZ
	PmAzKQxWbL9FgK/P6kK4izKOdRR7Ln/RsR6bZPsZxN1y2cqgTCUP1VRm9SA6dAy5RJjV4zv32+4
	9fHVx7BqN8T/+3e5pj5Kf6+09L3x3QApJ3hR7h6QxksiEEe2yvoQTsvE6oGqtP
X-Gm-Gg: AZFdTZcclu7xk9YFAoiT5fjG2qGrBImj60R08Vg5g/JnUhPGDoTypRtJsbXy6Li0vLt
	USsDjKQyVGpH4iAQTEwsPhtPFKYukY5d4elr562iuRDk/J7+0JpqEu4JzloR0rg8nZKxcNWrIdP
	6BXB27AqsuFu+CFBRqjJ/pt1c7Uv7yFnA3dHbEsjr97ER7imtWiQhBccVDsKmPpv3V2KzQPmnpQ
	GnCuqzMSsPYsG/HU3LOQFAvEvoobL93Zv/CcXnZ6z4qUxFgEzTDZiKZoVx2T4KJs0mozoC0f2vG
	HhNG+F25vwD37icpEElXJeE33KcMXsKjJDAl3vdZhDRV9TeXRQuqXROQN+Vl/+Ptk9X7l/tuFAb
	AJ+aBrQBY+zH0Mb3xroiHTJglXHvpGH/EtxPoBVaIKsP4LunS3sojx3E+amJvnJaYs8YOO34Ss3
	SH9Hl9fH58fm5eFlyokotk6r2Lw2hAdPSMy97etyYXCPgz2xiZauODnI6XS8woIS1KZNdWJ6jLg
	73NHdCRR5m9W5OzYLdtEXc0zPMMCy1y09Y0uslLUML9vKu6TsYTra+uxmSuEP99HUmNOAElnQmk
	bfCwlUfhqAx0OC1Xo1FMgEe8lydXUonemMF70uRAPxX2c++I9TvdRBQ=
X-Received: by 2002:a05:701a:6946:10b0:1b7:732f:f18 with SMTP id a92af1059eb24-1c9b60cf9d2mr27932295c88.11.1798859700573;
        Fri, 01 Jan 2027 19:15:00 -0800 (PST)
Received: from medusa.lab.kspace.sh ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm124910487c88.5.2027.01.01.19.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:14:59 -0800 (PST)
Date: Fri, 1 Jan 2027 19:14:57 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme-auth: do not retry commands when re-authenticating
Message-ID: <20270102031457.GB2956380-mkhalfella@purestorage.com>
References: <20270101220859.1203119-1-mkhalfella@purestorage.com>
 <sashiko-outbox-295062@kernel.org>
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
In-Reply-To: <sashiko-outbox-295062@kernel.org>

On Fri 2027-01-01 22:29:22 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme-auth: restricting NVME_SUBMIT_RETRY drops live re-auth
>   non-DNR retries
> --
> 
> commit 685f06153ee4aab970dfeea0c4f20311cec118b1
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-auth: do not retry commands when re-authenticating
> 
> This commit restricts NVME_SUBMIT_RETRY in nvme_auth_submit() to when the
> controller is in NVME_CTRL_CONNECTING, preventing authentication commands
> from being requeued indefinitely during error recovery on a live
> controller.
> 
> > diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> > index 418c327c34718..feaf94ab96c31 100644
> > --- a/drivers/nvme/host/auth.c
> > +++ b/drivers/nvme/host/auth.c
> > @@ -59,10 +59,13 @@ static int nvme_auth_submit(struct nvme_ctrl *ctrl, int qid,
> >  			    void *data, size_t data_len, bool auth_send)
> >  {
> >  	struct nvme_command cmd = {};
> > -	nvme_submit_flags_t flags = NVME_SUBMIT_RETRY;
> > +	nvme_submit_flags_t flags = 0;
> >  	struct request_queue *q = ctrl->fabrics_q;
> >  	int ret;
> >  
> > +	if (nvme_ctrl_state(ctrl) == NVME_CTRL_CONNECTING)
> > +		flags |= NVME_SUBMIT_RETRY;
> 
> [Severity: Medium]
> Does restricting NVME_SUBMIT_RETRY to NVME_CTRL_CONNECTING regress live
> re-authentication when the target returns a transient non-DNR status?
> 
> Without NVME_SUBMIT_RETRY, __nvme_submit_sync_cmd() leaves
> REQ_FAILFAST_DRIVER set, so nvme_decide_disposition() completes the
> command immediately instead of retrying or honoring CRD as enabled by
> 48dae46676d1 ("nvme: enable retries for authentication commands").
> 
> For sysfs-initiated key rotation such as dhchap_secret_store(), there is
> no failing NVME_SC_AUTH_REQUIRED I/O request to re-trigger authentication,
> so a transient non-DNR response silently aborts live key rotation after
> returning success to userspace.
> 
> The deadlock comes from REQ_FAILFAST_DRIVER conflating non-DNR retries in
> nvme_decide_disposition() with non-ready requeueing in
> nvme_fail_nonready_command() during NVME_CTRL_RESETTING.  Separating the
> two would fix the deadlock without dropping live re-auth retries.

Good point. I will address this in nvme_fail_nonready_command() by making
it fail authentication requests instead of requeuing them. They are
retried up to nvme_max_retries, and then error recovery can continue.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20270101220859.1203119-1-mkhalfella@purestorage.com?part=1
