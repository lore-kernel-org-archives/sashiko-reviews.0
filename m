Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582958;
	b=mKhd/QDziT5X/F/dL3Qz0BEAWrZ5i9tvs5YJMeaRAt4sJVas6qZx33C3EBoHGKihSNWp
	 ae0YHU1ggpnDvje4WHBj0b2f00PtYSkcKkjIgqWYZRKA8MBWO0dKmS7kJVpbJWFP88dyG
	 KmOLmo3gsU7QM7sUe5Pl4LqeKwzznnsKLHuJmz/WeejYUPWAUZjkxrrrVftgm/vOT8bhd
	 ATjeX4edFATPUkp/vx7M2O5hCkYzThmEPUJvXQtKeybLpqStkl7PUlTFYiUlSbOJXehwz
	 s1znolG/X3zjWoD7BsQtiOHf/9LQXswLLNQdqrreYH8iSFrMB0qXhGJMzlAhFDJs03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582958;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HjyfyderhyOb9AANNd4QCLWnDOz/FnHYy2P66WJLNGU=;
	b=rSge/Iv0GiulQJJzZGt+GZFdHD5Xk1m+GsuPozcCg3ZHQa0j76CwqUuDqwMQnYDt+ds/
	 daglf4Q5gTjKF2gZ6lY/76E9unhymI9R11AnKb000+nXYyaA04O5z3ML1OoILSza8l4AN
	 5vSffIIyJbKoFdn3JCwClt3imr/zUv4uQVaUtHahFsnPxkxhrbV7osN8oNgu5NKnJ6U6O
	 /cQwyW2tp+9WCNE5OVrcTBU1wpXX+Gkog7FiPyhzb3Pw3T+sYnfMUVe+i96oNx0Eu3XHm
	 DhqdkTc3kUy+cPvYDiAYYpLORvwN3sFAzHjGcSKhjFCr34TaryW9dRPkTojekfcabYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=W2WFfa0M;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42869606A32D;
	Fri, 18 Dec 2026 08:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42869606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=W2WFfa0M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HjyfyderhyOb9AANNd4QCLWnDOz/FnHYy2P66WJLNGU=; b=W2WFfa0MwvMKScP00RENwRGYqb
	fiJ6wbqmWJ0HDPyf0hbRmD6e89dcbrqAwU+zp0oaUEPCos7NyqaCvSeVAqvuvVkNfInkI2xSeP9TQ
	XPOWSjJW1elLahOwjqZTLZpZj0M9kjF5XkQqDq1tbqKiia/2HKeQ4vdI6mmLfa1LF3FE=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xeTRR-000000012Vk-336g;
	Fri, 18 Dec 2026 11:35:55 +0300
Message-ID: <4692ec75-43ff-43c5-93e2-470f27777667@minlexx.ru>
Date: Fri, 18 Dec 2026 11:35:53 +0300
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: pm660l: Add LCDB regulators
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
 <20261218-lcdb-pm660l-v1-3-8c4a50f55cc3@minlexx.ru>
 <sashiko-outbox-277002@kernel.org>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <sashiko-outbox-277002@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 11:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: pm660l: regulator@ec00 fails qcom,spmi-pmic
>    schema
> --
> 
> commit d31cc3aa7d79fa5e6c7a7e438f48bb3cce372a23
> Author: Alexey Minnekhanov <alexeymin@minlexx.ru>
> 
> arm64: dts: qcom: pm660l: Add LCDB regulators
> 
> This commit adds the disabled pm660l_lcdb regulator node with empty ldo
> and ncp child nodes under pmic@3 in pm660l.dtsi.
> 
> 
> [Severity: Low]
> Does adding regulator@ec00 under pmic@3 break make dtbs_check?
> ...
> Should Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml be
> updated with a matching patternProperty before or alongside this change?
> 


Yes, it does, [1] is a dependency for it, as described in cover letter.
This patch can be skipped for now until mfd/qcom,spmi-pmic.yaml is
updated.

[1] 
https://lore.kernel.org/all/20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com/

--
Regards,
Alexey Minnekhanov
