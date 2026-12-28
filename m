Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497847;
	b=0EyEiMKn8wB5g2w3hNuPoj57WJs5xteIrqdqD5LlQG970voQ96YmAC45zjwQ7W7/MLwp
	 IEB/xt+hDR8ip/fQK0jSuDPoyERTCsYVXg5mFxX4fNGK3la6NWbIR1qIBAzvtd7P7fOLV
	 4j0Pa3ia9F419cXhQ90zsC0WTp9gEpkpOFVe2MVOclpaIfsttdJo7ZMHVi4bTrlbP9zzL
	 Sc9jucTVhjSgcwKrg15aIvFRWakqDxSVGaEwrLOE1duWwL5g5mKP4t/fsmtQXTNQM2oZO
	 b/u5bidzd7GbfP4as5WGOkKUs7EPu8pVaxB8Ac4dhRFm2h8D5pFn5S9P08BVbZjekdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=F5ATQzb/4yDrTKdHDSdQYe+nTqK7S50wS/L1jMfm+dE=;
	b=4WIKAzTusLybi0s+QrHPYAWNwZOiK8vwUnqU8ZN5l1daoZtSHdevUBTaYegWh7P56+Sk
	 DPm7x08XJuL52Ch0ZrWot0kZD2oneRfCM/QZrpDIWkqEu3iBXEU5F9nVQhajSbYo5oUp+
	 rF6soVaGwrHM/KeT4Q9aweGPle3gY5KzhsEKDwSZYuxaYo2Eau93YF6gs25uNNhkxQuu7
	 j87VzILOVeF1C5Pelf0xVLPD4Ftx9uy0ltzNNJLHnUqcXJ9TqBqUKhE8bcKIl5RTitC7o
	 4+lP+goPXOjigsh/+dFa3N7v5SQkB3uBonIVqLkuMoTykB0tg+2k80Qed3trf9qkbdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gmLD2mZV;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CB4606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 22:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gmLD2mZV
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7000866eec.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 14:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798497846; x=1799102646; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5ATQzb/4yDrTKdHDSdQYe+nTqK7S50wS/L1jMfm+dE=;
        b=gmLD2mZVcPWhFbVveMq2zqdSNoecn0ICe4cvxvCuQwrsKan9x2S3dZK385MWaLUICy
         OLw+TMkXsXiu/8Z26sE5un5BgSUdPgMYc+hqPqKQcHgVWgJbHcS7ToG47hkPYquz5pqt
         i/xhan9wB32GaGnrpQdlFoApsiCR7n7tzmhwaLKy1PfvGyRE4PFlBSIO4sdmi0ONSBGx
         XMXndVq/VkkizWoXV13eRiGlTVcroXIpXtsQ+SHYQ8lrlJubcuBH6GJuwghNPnxnASkC
         dwuENSbkAUFR/0XEkSY2QpPgzHThBCDLx2BgIfSeMGlA8qFG0W0TyfnYOcOoPwwhTc23
         Q2EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497846; x=1799102646;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F5ATQzb/4yDrTKdHDSdQYe+nTqK7S50wS/L1jMfm+dE=;
        b=grbhK/E0m7y8TVECUxFCDwTddZ9slvPOpGJ9kngmzvL/x4v9M7T2pipC4XdrYZc2DL
         m9ecS6lEzy9nqvRxAd6TGV9a9+YUnxpr83zK4OTZvE/0LQfBAd9W10A/MCJad96+Cg4A
         WUbHCP8FF7AT25RWhyd/LBGsUMvp/b6EOH977Ibu22xazeidVOqDshDcGNeDjgEzAj55
         JMyX3jwbNPNE61w4w2LCurtHGn0AcfJakyPhUlclDfiiS/GEfsKfkce9txhyIV1It4fl
         D8KynFP5gRdicnNMTfzYUURGeZ+IGF0g0UoamauvScJ75jZ7UTwMlxb8OTXlqwHmClPI
         dwNQ==
X-Gm-Message-State: AB4q+uHgzw+EJEdDULtDpHVssQDVwNyewj+tJ3XkePj1eTX02hdNRg1w
	XRVczRKu5D5X3S+8wnK559XAZ5Md8/9Om3D6WCgpoj5irJbaREtoHPoogny8gTIKhkIh8ole3L3
	7llKLSHCXD5VLc2rvSjGNTQ949zjEvpsZrDeuX8prviZWCwsvjqx6G6gBkhcaE9bCIK6N5sCVt1
	j7T+aIR7Zfvsuul1f9EIY9dAzWvFti6+efjkNf7qDOrSL8sr+QNFneWwScikVD
X-Gm-Gg: AZFdTZft0xwAlHOhSBX38fUekJHzsM0Z73FSmszT2z0PkgliKI1fiQLg4MdVMiiF/+C
	2GVH5Q/Vb8i/nsY/LXx7hZos1525ivlRAEYS0bYguPZZFJFjFYht49DVjLjlx9tdYxfpPmjkxch
	eYKvydCrfSKOhJtWfAPn5BQd4C7jf6zA19gMciUFxtXMfQha7VwLXCj9Ye5bm4rqw8lfbpMDnFh
	+j61zucjmQ7t2ifAZgtqFEXyFTQGsas43rnCo/AZMclDKv1/m8kv212HeNLBSqSyhZdT8v9bOiv
	OJuqYun5+7dNmNCsf//xdal7CNywIXj+7zm6fkoIJLpkSuBVhb3tJ7iD4MJGCTJwazbL4zTeJx+
	K9I0uE/Z95gEhfzEgunSXNB0pAvr+Lu+kmcdvxhqt9PJJ/+xlP6JDB4nfNiggp/oVtGG+nF33WU
	YrVVr7u+pUw9v2lLrpS57+ZU8ii87r95+R8zIahxsIn5UwFkFgcwEenGLyF15naGtNkW2/vfvWM
	e7oA1MRp9OGNWTcINH1+o2Qj9nff6B9gHO/9AGvFRbd+9U/Iz9idDd1FGrt6Hp1VnZ0kS8S+Ajc
	V/QTZ5RicfPrroloANV3JNkcTdJr3QQ69VLesdcHDSwLFNlybyNf0pkrj8atnZidCMoUaXA=
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr30048988eec.19.1798497845914;
        Mon, 28 Dec 2026 14:44:05 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm38474083eec.9.2026.12.28.14.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:44:05 -0800 (PST)
Date: Mon, 28 Dec 2026 14:44:04 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 06/17] nvme: Rapid Path Failure Recovery read
 controller identify fields
Message-ID: <20261228224404.GF1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-7-mkhalfella@purestorage.com>
 <sashiko-outbox-286853@kernel.org>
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
In-Reply-To: <sashiko-outbox-286853@kernel.org>

On Thu 2026-12-24 04:20:47 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme: unlocked ctrl->cirn and ctrl->ciu updates race with sysfs
>   reads
> --
> 
> commit 000ea4cd947050bb2bc2a8b1d48d0cc91f56a58e
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Rapid Path Failure Recovery read controller identify fields
> 
> This commit reads the CIU, CIRN, and CCRL fields from the Identify
> Controller response into struct nvme_ctrl and exposes CIU and CIRN via
> sysfs.
> 
> > diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> > index 5296f9a118ce6..01f11d2ff1426 100644
> > --- a/drivers/nvme/host/core.c
> > +++ b/drivers/nvme/host/core.c
> > @@ -3738,6 +3738,10 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
> >  	ctrl->crdt[1] = le16_to_cpu(id->crdt2);
> >  	ctrl->crdt[2] = le16_to_cpu(id->crdt3);
> >  
> > +	ctrl->ciu = id->ciu;
> > +	ctrl->cirn = le64_to_cpu(id->cirn);
> > +	ctrl->ccrl = id->ccrl;
> > +
> >  	ctrl->oacs = le16_to_cpu(id->oacs);
> >  	ctrl->oncs = le16_to_cpu(id->oncs);
> >  	ctrl->mtfa = le16_to_cpu(id->mtfa);
> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> > index 65850d38337a3..bf2ed0b82baf2 100644
> > --- a/drivers/nvme/host/sysfs.c
> > +++ b/drivers/nvme/host/sysfs.c
> > @@ -491,6 +491,26 @@ nvme_show_int_function(queue_count);
> >  nvme_show_int_function(sqsize);
> >  nvme_show_int_function(kato);
> >  
> > +static ssize_t nvme_sysfs_ciu_show(struct device *dev,
> > +				   struct device_attribute *attr,
> > +				   char *buf)
> > +{
> > +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
> > +
> > +	return sysfs_emit(buf, "%02x\n", ctrl->ciu);
> > +}
> > +static DEVICE_ATTR(ciu, S_IRUSR, nvme_sysfs_ciu_show, NULL);
> > +
> > +static ssize_t nvme_sysfs_cirn_show(struct device *dev,
> > +				    struct device_attribute *attr,
> > +				    char *buf)
> > +{
> > +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
> > +
> > +	return sysfs_emit(buf, "%016llx\n", ctrl->cirn);
> > +}
> > +static DEVICE_ATTR(cirn, S_IRUSR, nvme_sysfs_cirn_show, NULL);
> > +
> >  static ssize_t nvme_sysfs_delete(struct device *dev,
> >  				struct device_attribute *attr, const char *buf,
> >  				size_t count)
> 
> [Severity: Low]
> Can nvme_sysfs_cirn_show() and nvme_sysfs_ciu_show() race with
> nvme_init_identify() updating ctrl->cirn and ctrl->ciu?
> 
> nvme_init_identify() runs via nvme_init_ctrl_finish() after sysfs
> attributes are exposed on probe and again on every controller reset or
> reconnect (for example from nvme_reset_work()), where the controller
> receives new values.
> 
> Neither the writes nor the sysfs reads hold ctrl->lock or use atomic
> accessors.  On 32-bit kernels nvme_sysfs_cirn_show() can observe a torn
> 64-bit value combining halves from the old and new controller instances,
> and both fields have a KCSAN data race.
> 
> Protecting ctrl->cirn with ctrl->lock or atomic64_t (since READ_ONCE()
> and WRITE_ONCE() do not prevent 64-bit tearing on 32-bit architectures)
> and ctrl->ciu with ctrl->lock or READ_ONCE()/WRITE_ONCE() would avoid
> the race.

The kernel only uses ctrl->ciu and ctrl->cirn when sending a CCR for
an impacted controller, and in nvme_ccr_work(). Both happen while the
impacted controller is FENCING or FENCED, where the state machine does
not allow a reset, so nvme_init_identify() cannot update them
concurrently.

The sysfs attributes follow the existing ones. cntlid, queue_count,
sqsize and kato are also read without locking and are updated on every
reset or reconnect.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=6
