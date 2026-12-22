Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977319;
	b=ASJ/ZXv8f1x+a+c/2KT30JSk3SqnvhmJ8GYnZ0PLPtgHMEUKCKzud+h/TZM1I3r5hMsa
	 pNPBNBjFD4jeAW4S9aYpg8N2c8kfqLz0MA7kj4be2k71/vk+mN4o7TR3Ao9y/vcbOu2cU
	 TDo+6ux42tRUMngYEDknNARQJEnk3LlArGT8LMtuOfR5I8qcXuwLWWExA/JHWY8qV/Zak
	 7iLlV0cImJS6K9h3PTiTOP0GhU3GJGLclAvIayGjbYqf5Uz9RfFYwdy3DcTQqrPWLWJYu
	 +9T1VlrK+4DMoJ4U5npj2TA5/2NGrSyZqOCefobGk+D5NtbFqHmoCGyspjP9R58GfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977319;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=jlui9izt63qH8cpqSowphwhtFw9JdoctesS/zXJPITE=;
	b=3wjLEHqMHpAIBM7OJocfpkRZk5kO2vLcOhg3xB+wfCVFTz6drRKXJGr6xMxkoyL1GopT
	 jt2e/ATIIWfwgWp3RnTyscHrmgAiugnWSXdhpYdCfgb5nVC5AmaZvv50eLAhzpvS3pMOB
	 ywqVOrMftTaSYX8Pr+AHlvt1abc3WdoXVdGFSc2r1UdzbDKgvprMvLe74HOkBH5FnP8Uf
	 bkZo1g42DD9ZSdm3s3YnlPfpBmoVuQ93vho16G91W9qltSieeTECoFb0Vppc1VWB2+BAu
	 nGUuosWagbBOD+d7NyCfwT4s6y0ntqu9vvZq+W48GVrfllmS+T69P9+E23hn65UF1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SntZATj;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACB2606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 22:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ACB2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SntZATj
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id fsurx2ZcqOOJng82Ax5fK3; Tue, 22 Dec 2026 22:08:38 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g829xtSovdTimg82AxusbI; Tue, 22 Dec 2026 22:08:38 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b2af4e6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=-iMMPDZqwL2xpkbNqxkA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jlui9izt63qH8cpqSowphwhtFw9JdoctesS/zXJPITE=; b=0SntZATjijp1iW7CbdOvsY4KVj
	lmG2QTHd2AwwQeT0hDDJaXummrcLnpxpcQNlElx3QafZD6Nndy/vlKLmFigOnWwiyddWQMxkO2G4W
	5l7bi760i8jNz/unus8aqRATJqsrblq1ag5erysqU/Xho+JSFNjyMvKkj2aIQJ4jPWk6jKyJr5XmM
	/2qZ+9eTtfAP7jvah7HLCHxf6/t+tSUo7O8E35baTclH7jT8Dvr4RoFWNwj34+hyRcgsotl/u4XZz
	f8s1OndF86kIN/Enoyj25IAn+jbIh+KmPFw1TvzlwE08FplDH5jGPeULfagTu1o6CKJdnfrUeO1ho
	goGKhCmQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35838 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg829-00000000VBP-2RSG;
	Wed, 23 Dec 2026 03:38:37 +0530
Date: Tue, 22 Dec 2026 14:08:36 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Brian Mak <brian@bmak.me>
Cc: sashiko-reviews@lists.linux.dev, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v2 9/9] hwmon: (it87) Restore limits and settings after
 resume
Message-ID: <8d7983e2-3cc5-4163-ba86-3510940452d0@roeck-us.net>
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-10-brian@bmak.me>
 <sashiko-outbox-283427@kernel.org>
 <6e5168bd-6a23-46cd-ba28-7f7b6bf351c1@bmak.me>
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
In-Reply-To: <6e5168bd-6a23-46cd-ba28-7f7b6bf351c1@bmak.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg829-00000000VBP-2RSG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:35838
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfN1IT3aob2ceJ7ZCSxY0jlo3Yh8hJUvqrX+S1RyshB/C79LB7hbLoNGVu4txX9sahGk5aCr9SXZwr47w2ZIPcnCr1OX7xns4Eb+5DZW14Y8ICjPCN7oZ
 DcA0/cL9foj844F7Tg9VqaQE6iRfjLXCwbJSJixrc35Rbnix4Gq04Q4sxq3W4+fnGoBirWwqry7t+CJXzzEPKswqtD+QpVYn4oZwbHh5huoLkf79JJ8tcuKu

On Mon, Dec 21, 2026 at 03:15:37PM -0800, Brian Mak wrote:
> On 12/21/26 2:40 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] hwmon: it87_suspend() ignores ERR_PTR return from
> >    it87_update_device()
> > --
> > 
> > commit 5a8cb4b6e797570b2d20a6966756eddf670569fe
> > Author: Brian Mak <brian@bmak.me>
> > 
> > hwmon: (it87) Restore limits and settings after resume
> > 
> > This commit refreshes cached register values before suspend and writes the
> > voltage, fan, and temperature limits, temperature offsets, fan clock dividers,
> > and beep settings back to the chip on resume.
> > 
> > > diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> > > index 972ddebccbe1f..c1e3202317e79 100644
> > > --- a/drivers/hwmon/it87.c
> > > +++ b/drivers/hwmon/it87.c
> > 
> > [ ... ]
> > 
> > > +static int it87_suspend(struct device *dev)
> > > +{
> > > +	/* Update the settings to restore on resume, see it87_resume() */
> > > +	it87_update_device(dev);
> > > +
> > > +	return 0;
> > > +}
> > 
> > [Severity: Medium]
> > Should it87_suspend() check the ERR_PTR return from it87_update_device()?
> > 
> > it87_update_device() returns ERR_PTR(-EBUSY) if it87_start_access() fails to
> > acquire the ACPI global lock or Super-I/O access, leaving cached values
> > unrefreshed and data->valid unchanged.
> > 
> > When data->valid is false (for example after set_temp() writes a temperature
> > offset), it87_resume() silently skips it87_restore_settings(), leaving user
> > limits and settings lost at their post-reset defaults.
> 
> I think this is fine. I'd rather not return out the error and abort suspend
> over this.
> 
I agree.

Guenter
