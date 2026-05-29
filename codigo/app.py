import json

def lambda_handler(event, context):
    # Aqui entraria a sua lógica complexa, conexão com DynamoDB, etc.
    print("Iniciando o processamento via AWS Lambda...")
    
    mensagem = "Olá! O orcamento da Toldos Ermelinda foi processado com sucesso na arquitetura Serverless."
    
    return {
        'statusCode': 200,
        'body': json.dumps({'mensagem': mensagem})
    }