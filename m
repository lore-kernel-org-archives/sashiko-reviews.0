Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747638;
	b=w/qFfbXgA8C8f/c3tqCOAuzfHuKLv6eOMucbgvSptllNO/d2VQnaatPQdM0mgIt9As/E
	 4agdlkG5LgRRVYEfASLRkd0IE+8qmMJHhnVt0O34wlkIUOVO5Nw2v3Sp7CcEUd86cjAMf
	 tvG78kX+dvM3tQ3UlPuqndOlIRd8AUqXQjgep5QCxMobCP4SZok/ZuxNlhE/l9+K8EQWp
	 1OdgvL0pWYQ+vCriwRsCDYa/Z1/LwSrpBXrc0+DlztxtCsYCxMjggEOjNsWgDXO0fg0Zu
	 pHLlZxRWBjigaTAiq2S0Wa+tiM6QlXkbp0CHcq1Ke0HeIpUIYgHPK4Xf4iDAN9fzwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747638;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=BFXwsh9xtJD8IvYuREYSgg68jK75FnndiRmQmOxH3wk=;
	b=tDcRQ4J++Uii5Hn/x0usKyZEBTMGcy+wJSMS8lmxofDD1Uv68UF/IXEaflC26VB1qlUt
	 oiwrJYp8s2zXMmMc4iNtTSpWHLlfdhP5kLJ1H2MrcFML9UkCR57RJP0V7YkvGOKjkRdng
	 Wvj21YL3Tuk6h/X5+6pSHIAFHMDK3PRC/2byp5Vpuj4Sijdl01lDLrDUmS/FNyT0t781i
	 NzZsfbHM2bY30TM+1bkIHs3B2hkJD2+sAlRZcagbhvNSLHKwuQSZn25wttCRWlfttp1hh
	 +tyUd4GcEHkskS0lbVaQbxZNuL3wZIuOsgb9gEJYaHuzo5WX/k36mICLuxnJkYU5Alg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="c/EChArt";
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CC6606A33B
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 16:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CC6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=c/EChArt
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id auiAxCGQmVK9Uay8bx1L1h; Tue, 08 Dec 2026 16:33:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ay8axwXJFYsqSay8bxz6oq; Tue, 08 Dec 2026 16:33:57 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b183175
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=pGLkceISAAAA:8 a=OuAmwvBVB4QLGzSgVT8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=BFXwsh9xtJD8IvYuREYSgg68jK75FnndiRmQmOxH3wk=; b=c/EChArtvpRK
	zhnajRFkny74ZsGoQ6YBzNyU8PiaJ2nQDvlDu2EMAkXCGp2q1rj3UcIx3CQBktaOK3f/6stbZn5Zw
	iROnZOA4PqknRe+J2GGwqOzCoUPcBA0Iz5aJByCca0LqbHt2yrWFpRaywGvdwp23OdVZDqDRVYXcS
	F8eFvqYgvxGSEfUjSacKOrPWzCdqSxM+N644o1MQEs2yD1RlFd6R3ORc12yHzevkRqeCI+07GI1iR
	PAupsVXemuRitKXEUkodcSuY/wis0i0fG0bCxzwrA4EDQjzHUQA9JtAghfpTP9nl4aZBkN3T6kSoD
	ufCByQz8yk7DVkjxi3pLtg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60064 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xay8a-00000000RPK-2BAK;
	Tue, 08 Dec 2026 22:03:56 +0530
Date: Tue, 8 Dec 2026 08:33:55 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Aveline Noir <jm5905938@gmail.com>
Cc: asafbertizlioglu@gmail.com, sashiko-reviews@lists.linux.dev,
	bakshansky.lists@gmail.com, sashiko-bot@kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Keep core temp_data on a list
Message-ID: <50d13099-fe4f-4bcd-92ef-84ebf39b66e5@roeck-us.net>
References: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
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
In-Reply-To: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xay8a-00000000RPK-2BAK
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60064
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 23
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCoJRyh9JYlmK8NohPTjr8+1V7MywDjFo47MYOIWQt3d7ZWqOhdhjuDGJfVqqk4UKZLYDY+UorD16HhgPcqoYt5DLXG4FWDW6utDgx1jV09/UIuPZon3
 8zj6rWdGzCcbp5wYdr4zQAQNoeLu6bDisWzIyANS0kXx3ZJ9/l17mwI0Z1d3+ReBtzVogcx9yvCniheSYjSuloHQUPYfTYaj32sWewMKbfZz+QZhHaSewCGv

On Mon, Dec 07, 2026 at 05:10:48PM +1100, Aveline Noir wrote:
> Core temp_data pointers are kept in pdata->core_data[], and each core
> takes a slot from an IDA bounded by the array size. The number of cores
> isn't known when the array is allocated, so its size has to be a safe
> upper bound.
> 
> The array is only used to find a core's temp_data when a CPU goes
> offline. Put core temp_data on a list in platform_data instead, and
> drop the array, the IDA and nr_cores. With index gone, add is_pkg_data
> to mark the package temp_data.
> 
> No functional change intended.
> 
> Suggested-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
> Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Applied.

Thanks,
Guenter
