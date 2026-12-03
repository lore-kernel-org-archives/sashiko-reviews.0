Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297068;
	b=q0hQ2FdqeGibS/omE77f1bLUy9R2vRHuc4iepTMUQxkguiZKLt3IkGbDLpvx0mmSMkSQ
	 cj9MwCk2unj9C2zf4r2mfD6rx5I2oTlCMr7TQFdDrEhfCpdvZN+0+spYvkTSK1N00+Vdj
	 saEARqIEMb8BkjFXIeg89N2ZOFb99ZnEWOLcLISqJccUuXDiL0VSY0Hq6LAIYdLP7AikY
	 j2nv/TGguzC9ssluSlXCSvB6vbk/ozCRneflokCDwWA5I4hSbYdrl7J77zeZXmxpmMaGM
	 FtZ9ixqQKnLLIgfTfnB2DCDvKJKKM7DEJgHgL1gIEjQDURx2WullifNIR8Kw+1ItIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297068;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=U03P9SwD3bTXbhiJ7Ar9ALCzyZfqo/afPhKWQcG6XvI=;
	b=XAnFCrMJ9fwy1mH5jHNqZdsniy48kW0C1PvaKhlNk7WQMFPLCZS1z4EZu6gdYnvvvq8l
	 EHMP614igqEIeqsm8QOTtMUFy628fNRve16D5qUNhfktDaZlZR4BfXJysOrDPTinwBO1G
	 CDel355D88W0IxAKf677f/FIDLsCZYbiLxUrdCxJbA8MnuI8SOrWTuBhpr/Wt0GzwhjWC
	 kMXPlb/PntPie+bRefyW4yj+fL8WxbaOykcv8uJSVSrymfKg6VHhOqw6EgABBpyd1HUIP
	 jSVtFWKkC3x5EHhdMYqf3MD8DP9v+KCId7q5z/2zpR+987qEIYMFDia9tfZ7mkvz7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rnjYg94o;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BB82606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 11:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB82606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rnjYg94o
Received: from [192.168.1.70] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id D1A5F20B7166;
	Thu,  3 Dec 2026 03:24:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D1A5F20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796297060;
	bh=U03P9SwD3bTXbhiJ7Ar9ALCzyZfqo/afPhKWQcG6XvI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rnjYg94oQdvBkzi4G1zpfe5PNb9kYZP47ixco4v5qZTnsQwLUhc+bJjyGBENlbwyQ
	 XJZo6f/Vn9bUAbgUmaksK6q2FJgD6c34wrLFs6zeym9sX3Q1bs0RzxTEB4cYYp9/vK
	 JWbgarrffGnyxICKP7QUIjZ5bMYdflnotsSscidg=
Message-ID: <0a87db79-ea96-4942-a86c-3d7e43e01793@linux.microsoft.com>
Date: Thu, 3 Dec 2026 16:54:18 +0530
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mshv_vtl: Add a per-CPU transition statistics ioctl
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
References: <20261203054302.3544702-1-namjain@linux.microsoft.com>
 <sashiko-outbox-247221@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <sashiko-outbox-247221@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/2026 11:38 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mshv_vtl: raw_spinlock_t on VTL switch path causes VP stalls
>    and EAGAIN UAPI
> - [Medium] mshv_vtl: unaligned per-CPU mshv_vtl_cpu_stats causes
>    cacheline false sharing
> --

I am going to resolve these two review comments, and add a couple more
changes and send it as v3.

Regards,
Naman

