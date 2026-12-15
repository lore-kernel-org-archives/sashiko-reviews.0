Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356640;
	b=cCmprdcppZGh2zpTg6ofAx2zYvquBUZCOz1UtyNTtSx7f6NXA7cxZ+KmPVwgRhTPISD9
	 C2w1mbULrD62ATwKZcejqT0uW476eDxnUToXiaVpU572F4+DTXdthNu6eI6R5uHOTfxPO
	 pqCte7c40kT4p4AlRYpcWZdNU4q5/eHTbuGKZ9ihmhadzw4qeEkEUefoB4BUWXpOy/EP9
	 D1uwTgBBQz8K6LSfUDqRc5tljSvf5HcI5XZCOP+D3xEGGxJhw7V9REDgdFMsCsWJUcVms
	 +0pwWDvTH1Bj5HPpjRXM0LM+HWwRk1Tvy7cob3ANYOzNtxqcHE+AS/iiIBFyJkBl01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356640;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=H8sOieW4HbHyYOXFbHOaqv8J6qai5l5n3SE0MGdjuko=;
	b=jy9oh3Q8BWa2KryqCt24lAp15bglPKekPkiYlSVrhEbSwOmzZYXEt8f5ZihX71kQpia2
	 wmhEXuOZejpHffaI0lFWnML0aWAezsagc/bX9fUSaaDTSfblebDtqnyoo2xlbsnVWh+VC
	 U/CQsjiB4ImGfi093hycX7giqu5YdquKTXFugpXEFb0VIlX00HiAO5FRez3MusrXjk2nw
	 X7kDrRdnJFtIEqFU8lduXB/ccnPUeLDBtpMhEs2vQ1xO/N65QdUTOZC9aIcopzDn9JtLU
	 maEZjZfArkOhRE2lR/K0F4zUlq4G9XwbYH0fr0WsoYE0aP8d8l9eI6tZF59M6ZSnWHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ut3gzfTF;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4115606A687
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4115606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ut3gzfTF
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id dT4WxrXUe4vCDdWZCxBGbb; Tue, 15 Dec 2026 17:43:58 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWZBx4UNAYsqSdWZCxVeXl; Tue, 15 Dec 2026 17:43:58 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b217c5e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=xNf9USuDAAAA:8
 a=nGYPxU5S1NsEpa-GCqcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=H8sOieW4HbHyYOXFbHOaqv8J6qai5l5n3SE0MGdjuko=; b=ut3gzfTF3FSwFY4kNuxysEgx59
	1UXHgqNGFrs1qnvMOxF+2L1LTkD2nylA/K/tU/KO8zTXATSgqNTlPx6F7gemMMtBSCg2GmX5lfxdY
	02FyMROK0ApJ0o4RSsv6RwEIyn/Ktp98Uhv69ETbU5NxPnYwLVwisO0enY0qfGlr2aCzjq9o/m58+
	pt4/jxKDOL8VReYP/mwaJ5MNHC54R7/BE2A8C2RzPw/kY9WJ1KSn6F405mzvHEgqahmDWCM0BSz5N
	Qexf+62YWVxkWb3xFA4ikyQLUDxHQk9pBhM+59YOW4ivCAf8yZXzj4qoWpP/dj6dMx8tXSLbZppH+
	INIRVryA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34662 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWZA-00000001Rtb-0QVp;
	Tue, 15 Dec 2026 23:13:56 +0530
Date: Tue, 15 Dec 2026 09:43:54 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v4] hwmon: (surface_fan) Expose fan1_min when
 minimum-speed command is supported
Message-ID: <50d2d7e7-a752-4940-87e3-b762b69aeae0@roeck-us.net>
References: <20261214050526.924043-1-emfox@debian.org>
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
In-Reply-To: <20261214050526.924043-1-emfox@debian.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWZA-00000001Rtb-0QVp
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34662
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 67
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBvGOHULmsGg0lBz2LHekAqZCMseRQEyFtfun83d/+SzN+Zl+3Jrb+H95C1af9AX6xcz7lFGU8vH4GtTco5bNcSqBWWn8TkgVYp5r11AsevoclVEnQAO
 PJ9HwID//1OAwMMWGepPNSGaqrtqOHRr490Hx9GmjjzHR2xkN2F/ijtE5IeXNllrcTcy9mRYnMQt900oryRFLDoyG/kEqD2FOMb4j4aEpFeVCFnEJgxygX2M

On Mon, Dec 14, 2026 at 01:05:26PM +0800, Emfox Zhou wrote:
> The EC FAN 0x0b command sets a minimum fan speed; 0 restores the
> default.  Expose it as fan1_min, gated by the has_fan_min property
> added by the platform/surface patch (Message-ID:
> <20261213055006.1963587-1-emfox@debian.org>).
> 
> The EC keeps its own curve; reads return the last value written.
> FAN 0x17 has no response on the tested Surface Pro 8.  Values are
> clamped to 0..U16_MAX.
> 
> The EC cannot read the floor back; fan1_min returns the last value
> successfully written through the attribute, and is 0 until then.  The
> floor is cleared when the driver is unbound and re-applied after resume
> or hibernation restore.
> 
> Tested on a Surface Pro 8: writing 3000 reads back 3000; writing 0
> clears the request.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Applied.

Thanks,
Guenter
