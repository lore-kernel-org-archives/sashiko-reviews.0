Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495979;
	b=UJa06AEChaKovv8g3rYm7JkHggGcrTz4HGD7iQIA9rtjz9zzlNROdVFycsC7TPBoqqbQ
	 NTOqrA+gYlqBaiBVKOZV+gWjxFbuFOaMqu5McmungTGzmlfJXerEsEijhKSezXWPU3ixX
	 9ivkNYcohbhrsp09VsKIxQdpKrHgkTbUq4Ds3oC5fzDTxO7fEgOVyQKf8vj4U8RJRF/jm
	 HkY7oXXg2cNBujp5RMjqkpMbxzWy7mNJRL9WKw/pWKC7nIpjORpSQBCUVyd8GXPV6N9AU
	 7cZk5MaR++4kH3ANFGzEBKWgcmkNQR2iJJ66xAspoly5rv9jZoVIwH4x64R+aG0whIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=fVKfLuUmm7kkoC//4srPFZl5jcMMQIK4tR+Pv4ssvRk=;
	b=iaQk7pKn2hTGzkS0cmTaub8fODF5ODa2Ert+tIi+fTxrN+ojZmH2vzGueVSw8LXtflTl
	 B77rJZgN8x7gjQ57WE2nPxDNn+ogNMVymfgbVIXPh/oPWjoZjwAmI4CbdSGEXCVRl0bFH
	 XEJAOokQY4JSb5oyR7qTuH2Fvrw1E6uznhfEAMYuJMs89u0k2PQEc7WRlS0eFhbfksUea
	 FMWjamt8DsrvmstOEa6o2Dn8XxWBdfbBVtwpQh4YTNPcFaMdr5ybnigUZ4zYE7p1Zj++N
	 mGj/X9H06rtBxQ2gxqkADEvlDAHEMGIaZp+NS0aRf9i/+O8qbBoi5LBhw5tkfLTLCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BnQ3wk5y;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B71606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 22:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BnQ3wk5y
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso10750613eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 14:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798495978; x=1799100778; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fVKfLuUmm7kkoC//4srPFZl5jcMMQIK4tR+Pv4ssvRk=;
        b=BnQ3wk5yRvgyTx+cdaSsj7t0cPZ2h+qo+aLR6yyCoYLXf3gzIkn+sQ2mLwdUVuHAqN
         uLErMLSFYpT+Y04pSnRHNM/Eibby7BbZY5loE1Lx2R7MGd34+/ytLw2UikUc3Hs7SwL/
         jeutrxw8f+5TYlpyiN9lWQWJLu/BcIWDZS2WBKpGPnH1Z+zMLEC/R+FOk9Qw45IQ+x1P
         zuFqOAddbKDYHnsjuBuShY1V2D4sBjDV4fmJHV+Io2YG9VWb/PtkfUHJ5PwVcnvCWHZR
         aSKJb4z4CeByTMT4CXicw6G+xDWwqVGCmAiVeBPlbOQK0fZUDMkn0xXFY/rfQ9tlO82C
         Udxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495978; x=1799100778;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fVKfLuUmm7kkoC//4srPFZl5jcMMQIK4tR+Pv4ssvRk=;
        b=ZFIUFx/KdWFYNZFwUYRwk9HaKxPZIRPGXEgbYi6OAvzYXULOQPRYg3wZvk/hjoBfiR
         2razR4OrE53Gnqc0jT0byG8sraLcBGUexMG/tiiNm1EiRVQl/KLQAvx2iXjlen3akmr5
         jyyfOU+CWcJQEq8HcTBvJLAgAe8TagL8QlkQABdsLknFewH2Uv9hfYRxrDXb/Hb7feBr
         XzWvZXzRO4UiG9aQPjdJ8fawAL4aXyNluf+Kja0p7cWu6Uu171tbfg/o5vJEE47+XwRb
         osmgb6tY1QpNyLcdli7fpKTCkvAav0K9oCLyAscelsQDSFo591M1IPYaqi1XgHCUu1Sq
         5h1w==
X-Gm-Message-State: AB4q+uH4XjKhKJmOP7ChiuUPlEAAW9m6n0RlN2PVVUrzjitSD7/ldDkR
	CYqSFhFS+bgrFBYqX3u2Fi74TPU7Elghyct/HgY45n0JKVVFenp4ULKRmoj/94QZ+Lcm2UXl0rl
	ar3KSDPqYndLgQFbHqLqgk5JQpDLYRt6lWRehQnpQTLlFrEnEcSFhosCZn7A3M+6JcjZXRogM/i
	UVIuc1bq93wWKwunZTYYmzYGsL5A8bLg58VZ0ZEAS81ogWxkZq5RGLNxU1Qq1V
X-Gm-Gg: AZFdTZcSnuen2J3iovJFeyUVRScrWwyI0i/RfIY59yai+ex6acTlruPxtNiHEeeHXB3
	SIUalfi8h7KxH2aZ/MkYdi3gNhdyWS2ZUSDcVlULjGRZJ2r/AcNmefkT7joFglLInOl/DvcpdIl
	Cxf/zIGOHtrv3RtpUpWw04cyF8wrhFmSieQRrX2Z4PfmK7SF00ewXU8cOXhETEEFPVAgZY1tMjU
	tzOe9+fqbDVkhBxIMcdUtKAJD0FiyvEwwb7P7/SJcCAV+1EYA8bZOwDlQ1JoaHb2JgO459Nordp
	MKO/7HBD/luulQHmAicqjS7rOuo3Ev7lnQjM8tRCJbW4lzSReUUcRGgvmu766637RBYL88rnHFD
	/x5ecoJ9fY2svwoh1lv2ryDhDiSLw7MsJ29Wpw/3Ft2z42wwaZLGYL5Qn/qYTijAqtbY3ggM7LB
	Mz3Ivu6Rs7UJH3GD58Tihx5ayErGAbWn/XMPOmKOx3v/HeiuYuXXuzibbLZD7SGgPLD/BGP+ubV
	diBgxk3H6Th78iSxvA2Wo1DDDHEI3VD5rkRSdHsyHcSECWPYMEELc31rN4giPpk5sgyW4cEzOBl
	ZNEhw8N/mSeLiJka/tdKgdrlInZ4m8x0f+DoBQ3nvl5ovU3ACbbPzZbHCAjwd5COoc1LaNA=
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr30134418eec.18.1798495977070;
        Mon, 28 Dec 2026 14:12:57 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm34817976eec.26.2026.12.28.14.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:12:56 -0800 (PST)
Date: Mon, 28 Dec 2026 14:12:55 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 04/17] nvmet: Implement CCR logpage
Message-ID: <20261228221255.GD1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-5-mkhalfella@purestorage.com>
 <sashiko-outbox-286857@kernel.org>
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
In-Reply-To: <sashiko-outbox-286857@kernel.org>

On Thu 2026-12-24 04:27:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvmet: nvmet_execute_get_log_page_ccr() rejects valid
>   lengths, ignores LPO
> --
> 
> commit 91951935cbaea3b295aa9ff37ff0fc45c61cd89f
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Implement CCR logpage
> 
> This commit adds support for the Cross-Controller Reset (CCR) log page
> (LID 0x1e) in the NVMe target, reporting pending and completed CCR entries
> for a controller and optionally clearing completed ones.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index e383fc63ece64..b18a49a962b45 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> [ ... ]
> > @@ -617,6 +618,51 @@ static void nvmet_execute_get_log_page_features(struct nvmet_req *req)
> >  	nvmet_req_complete(req, status);
> >  }
> >  
> > +static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
> > +{
> > +	struct nvmet_ctrl *ctrl = req->sq->ctrl;
> > +	struct nvmet_ccr *ccr;
> > +	struct nvme_ccr_log *log;
> > +	int index = 0;
> > +	u16 status;
> > +
> > +	if (req->transfer_len != sizeof(*log)) {
> > +		status = NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
> > +		goto out;
> > +	}
> [ ... ]
> > +	/* Cleanup completed CCRs if requested */
> > +	if (req->cmd->get_log_page.lsp & 0x1)
> > +		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> > +	mutex_unlock(&ctrl->lock);
> > +
> > +	log->ne = cpu_to_le16(index);
> > +	status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
> > +	kfree(log);
> > +out:
> > +	nvmet_req_complete(req, status);
> > +}
> 
> [Severity: Medium]
> Should nvmet_execute_get_log_page_ccr() reject transfer lengths other than
> sizeof(*log)?
> 
> Under TP8028, the CCR log page is variable-length (an 8-byte header plus
> ne 8-byte entries), while sizeof(*log) reflects nvmet's internal 4096-byte
> NVMF_CCR_PER_PAGE cap.  A spec-compliant host or tool such as nvme-cli that
> reads the 8-byte header first or requests 8 + 8 * ne bytes will fail.

This follows what the existing fixed size log pages in nvmet do.
nvmet_execute_get_log_page_rmi() uses the same length check,
nvmet_execute_get_log_page_smart() and
nvmet_execute_get_log_changed_ns() also require the full log page
length. The host side of this series reads the whole CCR log page in
one command, and a host that asks for a shorter length gets an error
with DNR set rather than partial data.

> 
> This also ignores nvmet_get_log_page_offset(req->cmd) even though
> nvmet_execute_identify_ctrl() advertises Log Page Offset support in id->lpa;
> a non-zero offset request silently receives offset-0 data while still
> clearing completed entries if lsp bit 0 is set.

The same applies to the log page offset. Only the discovery log page
uses nvmet_get_log_page_offset() today. None of the log pages in
admin-cmd.c use it, even though id->lpa advertises it. If nvmet should
support partial reads at an offset, that should be done for all of
these log pages in a separate change rather than only for the CCR log
page.


> 
> Finally, returning NVME_SC_SGL_INVALID_DATA without checking
> NVME_CMD_SGL_ALL or setting req->error_loc is invalid on PRP-only PCIe EPF
> admin queues, where nvmet_parse_admin_cmd() forbids SGLs.

Agreed. I will use nvmet_check_transfer_len() which returns
NVME_SC_INVALID_FIELD for a PRP command, NVME_SC_SGL_INVALID_DATA for
an SGL command, and sets req->error_loc.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=4
