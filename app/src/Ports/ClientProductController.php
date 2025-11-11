<?php

declare(strict_types=1);

namespace App\Ports;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class ClientProductController extends AbstractController
{
    #[Route('/test', name: self::class, methods: ['GET'])]
    public function clientProducts(): Response
    {
        return JsonResponse::fromJsonString('{"key": "value"}')->setSharedMaxAge(300);
    }
}
